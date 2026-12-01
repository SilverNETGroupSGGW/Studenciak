import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pou_student/helpers/notification_service.dart';
import 'package:pou_student/models/item/consumable/burger.dart';

import 'helpers/test_helpers.dart';

void main() {
  setUpAll(registerTestFallbacks);
  setUp(setUpFakeNotifications);
  tearDown(tearDownFakeNotifications);

  Matcher about(Duration expected) => predicate<Duration>(
    (d) => (d - expected).inSeconds.abs() <= 5,
    'within 5 s of $expected',
  );

  MethodCall onlySchedule() {
    final calls = scheduledNotifications();
    expect(calls, hasLength(1));
    return calls.single;
  }

  group('decision logic per notification', () {
    test('energy 0: remind to sleep in 30 seconds', () async {
      await NotificationService.scheduleEnergyNotification(0);
      final call = onlySchedule();
      expect((call.arguments as Map)['id'], 1);
      expect(scheduledDelay(call), about(const Duration(seconds: 30)));
    });

    test(
      'energy above 0: remind after 24 h plus one minute per energy point',
      () async {
        await NotificationService.scheduleEnergyNotification(40);
        expect(
          scheduledDelay(onlySchedule()),
          about(const Duration(hours: 24, minutes: 40)),
        );
      },
    );

    for (final (hunger, minutes) in [(0, 5), (10, 5), (11, 11), (60, 60)]) {
      test('hunger $hunger: "Burczy w brzuchu" in $minutes min', () async {
        await NotificationService.scheduleHungerNotification(hunger);
        final call = onlySchedule();
        expect((call.arguments as Map)['id'], 2);
        expect((call.arguments as Map)['title'], 'Burczy w brzuchu');
        expect(scheduledDelay(call), about(Duration(minutes: minutes)));
      });
    }

    for (final (happiness, minutes) in [(5, 5), (6, 6), (50, 50)]) {
      test('happiness $happiness: notification in $minutes min', () async {
        await NotificationService.scheduleHappinessNotification(happiness);
        final call = onlySchedule();
        expect((call.arguments as Map)['id'], 3);
        expect(scheduledDelay(call), about(Duration(minutes: minutes)));
      });
    }

    test(
      'health 30 or less: 30 seconds, otherwise one minute per point',
      () async {
        await NotificationService.scheduleHealthNotification(30);
        await NotificationService.scheduleHealthNotification(60);
        final calls = scheduledNotifications();
        expect(scheduledDelay(calls[0]), about(const Duration(seconds: 30)));
        expect(scheduledDelay(calls[1]), about(const Duration(minutes: 60)));
      },
    );

    test(
      'weight: nothing from 55 up, 5 min below 55, 1 min at 40 or less',
      () async {
        await NotificationService.scheduleWeightNotification(55);
        expect(scheduledNotifications(), isEmpty);

        await NotificationService.scheduleWeightNotification(50);
        await NotificationService.scheduleWeightNotification(40);
        final calls = scheduledNotifications();
        expect((calls[0].arguments as Map)['title'], 'Student ma niedowagę');
        expect(scheduledDelay(calls[0]), about(const Duration(minutes: 5)));
        expect((calls[1].arguments as Map)['title'], 'Krytyczna masa ciała');
        expect(scheduledDelay(calls[1]), about(const Duration(minutes: 1)));
      },
    );
  });

  group('a failing notification plugin', () {
    void failOn(Set<String> methods) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(notificationsChannel, (call) async {
            notificationCalls.add(call);
            if (methods.contains(call.method)) {
              throw PlatformException(code: 'test_error');
            }
            return true;
          });
    }

    // init() is static state; leave it working for the other tests.
    tearDown(() async {
      failOn({});
      await NotificationService.init();
    });

    test('init does not throw and disables scheduling', () async {
      failOn({'initialize'});
      await NotificationService.init();
      await NotificationService.requestPermission();
      await NotificationService.scheduleHungerNotification(50);

      expect(notificationCalls.map((c) => c.method), ['initialize']);
    });

    test('init does not ask for permissions', () async {
      failOn({});
      await NotificationService.init();

      expect(notificationCalls.map((c) => c.method), ['initialize']);
    });

    test('a save still completes and refreshes the UI', () async {
      failOn({'zonedSchedule', 'cancel'});
      final h = ControllerHarness();
      addTearDown(h.controller.dispose);
      var refreshes = 0;
      h.controller.addListener(() => refreshes++);

      await h.controller.savePou(makePou(money: 7));

      expect(h.pou.money, 7);
      expect(refreshes, 1);
    });
  });

  test('reminders do not need the exact alarm permission', () async {
    await NotificationService.scheduleHungerNotification(50);

    final details =
        (onlySchedule().arguments as Map)['platformSpecifics'] as Map;
    expect(details['scheduleMode'], 'inexactAllowWhileIdle');
  });

  group('rescheduling on every save', () {
    late ControllerHarness h;

    setUp(() => h = ControllerHarness());
    tearDown(() => h.controller.dispose());

    test(
      'an awake student gets energy, hunger and happiness reminders',
      () async {
        await h.controller.savePou(
          makePou(energy: 0, hunger: 8, happiness: 30),
        );

        expect(cancelledNotificationIds(), [1, 2, 3]);
        final calls = scheduledNotifications();
        expect(calls.map((c) => (c.arguments as Map)['id']), [1, 2, 3]);
        expect(scheduledDelay(calls[0]), about(const Duration(seconds: 30)));
        expect(scheduledDelay(calls[1]), about(const Duration(minutes: 5)));
        expect(scheduledDelay(calls[2]), about(const Duration(minutes: 30)));
      },
    );

    test('a sleeping student only has reminders cancelled', () async {
      await h.controller.savePou(makePou(isSleeping: true, energy: 0));

      expect(cancelledNotificationIds(), [1, 2, 3]);
      expect(scheduledNotifications(), isEmpty);
    });

    test(
      'low health and weight never trigger a notification from the game',
      () async {
        await h.controller.savePou(makePou(hp: 5, weight: 35));

        expect(
          scheduledNotifications().map((c) => (c.arguments as Map)['id']),
          isNot(anyOf(contains(4), contains(5))),
        );
      },
    );

    test('eating moves the hunger reminder later', () async {
      await h.seed(makePou(hunger: 20));
      await h.controller.consumeItem(const Burger());

      final hungerCall = scheduledNotifications().firstWhere(
        (c) => (c.arguments as Map)['id'] == 2,
      );
      expect(scheduledDelay(hungerCall), about(const Duration(minutes: 50)));
    });
  });
}
