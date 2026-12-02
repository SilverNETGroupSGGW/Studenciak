import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Without a successful init there is no valid icon to show a reminder with.
  static bool _initFailed = false;

  /// Reminders are optional, so a failure here must never stop the game.
  static Future<void> _guard(
    String action,
    Future<void> Function() body,
  ) async {
    try {
      await body();
    } catch (error, stackTrace) {
      debugPrint('Notifications: $action failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  static Future<void> init() async {
    _initFailed = true;
    await _guard('init', () async {
      await _initialize();
      _initFailed = false;
    });
  }

  static Future<void> _initialize() async {
    tz.initializeTimeZones();
    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
    );

    await _notificationsPlugin.initialize(settings: initSettings);
  }

  /// Shows a system dialog, so call it only once the app is on screen.
  static Future<void> requestPermission() => _guard('permission', () async {
    if (_initFailed) return;

    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidImplementation?.requestNotificationsPermission();
  });

  static Future<void> _scheduleGenericNotification({
    required int id,
    required String title,
    required String body,
    required Duration delay,
  }) async {
    if (_initFailed || delay.inSeconds <= 0) return;

    await _guard('schedule', () async {
      final scheduledDate = tz.TZDateTime.now(tz.local).add(delay);

      await _notificationsPlugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'student_health_channel_v3',
            'Powiadomienia o zdrowiu',
            importance: Importance.low,
            priority: Priority.low,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    });
  }

  static Future<void> scheduleEnergyNotification(int currentEnergy) async {
    final delay = currentEnergy == 0
        ? const Duration(seconds: 30)
        : Duration(minutes: currentEnergy) + const Duration(hours: 24);
    await _scheduleGenericNotification(
      id: 1,
      title: 'Zagrożenie',
      body:
          'Po 24 godzinach braku snu następują zmiany w mózgu. Połóż studenta spać.',
      delay: delay,
    );
  }

  static Future<void> scheduleHungerNotification(int currentHunger) async {
    final delay = currentHunger <= 10
        ? const Duration(minutes: 5)
        : Duration(minutes: currentHunger);

    await _scheduleGenericNotification(
      id: 2,
      title: 'Burczy w brzuchu',
      body: 'Student przymiera głodem. Daj mu coś do jedzenia',
      delay: delay,
    );
  }

  static Future<void> scheduleHappinessNotification(
    int currentHappiness,
  ) async {
    final delay = currentHappiness <= 5
        ? const Duration(minutes: 5)
        : Duration(minutes: currentHappiness);

    await _scheduleGenericNotification(
      id: 3,
      title: '"Nie, nie jest ok"',
      body:
          'Student jest przygnębiony od jakiegoś czasu. Znasz sposoby na zmianę tego stanu...',
      delay: delay,
    );
  }

  static Future<void> scheduleHealthNotification(int currentHealth) async {
    final delay = currentHealth <= 30
        ? const Duration(seconds: 30)
        : Duration(minutes: currentHealth);

    await _scheduleGenericNotification(
      id: 4,
      title: 'Student Ci umiera',
      body: 'Młody wiek wybacza, ale bez przesady. Zajmij się studentem',
      delay: delay,
    );
  }

  static Future<void> scheduleWeightNotification(int currentWeight) async {
    if (currentWeight >= 55) return;

    final delay = currentWeight <= 40
        ? const Duration(minutes: 1)
        : const Duration(minutes: 5);

    final title = currentWeight <= 40
        ? 'Krytyczna masa ciała'
        : 'Student ma niedowagę';
    final body = currentWeight <= 40
        ? 'Student niedługo będzie ważyć mniej niż plecak licealisty. Zacznij go karmić'
        : 'NAKARM GO';

    await _scheduleGenericNotification(
      id: 5,
      title: title,
      body: body,
      delay: delay,
    );
  }

  //static Future<void> scheduleXYZNotification() ...

  static Future<void> _cancel(int id) =>
      _guard('cancel', () => _notificationsPlugin.cancel(id: id));

  static Future<void> cancelEnergyNotification() => _cancel(1);
  static Future<void> cancelHungerNotification() => _cancel(2);
  static Future<void> cancelHappinessNotification() => _cancel(3);
  static Future<void> cancelHealthNotification() => _cancel(4);
  static Future<void> cancelWeightNotification() => _cancel(5);
  //cancellation XYZNotification
}
