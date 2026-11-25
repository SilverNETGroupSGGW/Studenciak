import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pou_student/controllers/achievement_controller.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/achievement/achievement.dart';
import 'package:pou_student/models/achievement/achievement_statistics.dart';
import 'package:pou_student/models/pou.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import '../mocks/achievement_repository_mock.dart';
import '../mocks/pou_repository_mock.dart';

const notificationsChannel = MethodChannel(
  'dexterous.com/flutter/local_notifications',
);

/// Method calls the app sent to the notification plugin, recorded instead of
/// reaching the OS.
final List<MethodCall> notificationCalls = [];

/// NotificationService talks to the real plugin singleton, so every test that
/// saves the student needs the Android implementation and a fake channel.
void setUpFakeNotifications() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  AndroidFlutterLocalNotificationsPlugin.registerWith();
  notificationCalls.clear();
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(notificationsChannel, (call) async {
        notificationCalls.add(call);
        return null;
      });
}

void tearDownFakeNotifications() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(notificationsChannel, null);
}

List<MethodCall> scheduledNotifications() =>
    notificationCalls.where((c) => c.method == 'zonedSchedule').toList();

List<int> cancelledNotificationIds() => notificationCalls
    .where((c) => c.method == 'cancel')
    .map((c) => (c.arguments as Map)['id'] as int)
    .toList();

/// Delay between now and the moment a recorded `zonedSchedule` call fires.
Duration scheduledDelay(MethodCall call) {
  final args = call.arguments as Map;
  final at = DateTime.parse(args['scheduledDateTimeISO8601'] as String);
  return at.difference(DateTime.now());
}

Pou makePou({
  int money = 100,
  int energy = 50,
  int hp = 80,
  int hunger = 50,
  int happiness = 50,
  int weight = 80,
  int cleanliness = 50,
  int education = 50,
  int stress = 40,
  int caffeine = 30,
  int beer = 30,
  int level = 1,
  int experience = 0,
  bool isSleeping = false,
  bool isTakingShower = false,
  DateTime? lastUpdated,
  DateTime? taskDate,
  int taskType = -1,
  int taskTarget1 = 0,
  int taskTarget2 = 0,
  int taskProgress = 0,
  bool taskThresholdReached = false,
  bool taskFailed = false,
}) {
  return Pou(
    id: 1,
    name: 'Test',
    money: money,
    energy: energy,
    hp: hp,
    hunger: hunger,
    happiness: happiness,
    weight: weight,
    cleanliness: cleanliness,
    education: education,
    stress: stress,
    caffeine: caffeine,
    beer: beer,
    level: level,
    experience: experience,
    isSleeping: isSleeping,
    isTakingShower: isTakingShower,
    lastUpdated: lastUpdated ?? DateTime.now(),
    taskDate: taskDate,
    taskType: taskType,
    taskTarget1: taskTarget1,
    taskTarget2: taskTarget2,
    taskProgress: taskProgress,
    taskThresholdReached: taskThresholdReached,
    taskFailed: taskFailed,
  );
}

/// The extra 30 s keeps `Duration.inMinutes` from flaking at the boundary.
DateTime minutesAgo(int minutes) =>
    DateTime.now().subtract(Duration(minutes: minutes, seconds: 30));

void registerTestFallbacks() {
  registerFallbackValue(makePou());
  registerFallbackValue(const AchievementStatistics());
  registerFallbackValue(
    const AchievementProgress(
      achievementId: 'x',
      value: 0,
      completedMilestones: 0,
    ),
  );
}

class ControllerHarness {
  final MockPouRepository pouRepository = MockPouRepository();
  final MockAchievementRepository achievementRepository =
      MockAchievementRepository();
  late final AchievementController achievements = AchievementController(
    repository: achievementRepository,
  );
  late final PouController controller = PouController(
    pouRepository,
    achievements,
  );

  ControllerHarness() {
    when(() => pouRepository.savePou(any())).thenAnswer((_) async {});
    when(
      () => achievementRepository.saveStatistics(any()),
    ).thenAnswer((_) async {});
    when(
      () => achievementRepository.saveProgress(any()),
    ).thenAnswer((_) async {});
  }

  /// Puts [pou] into the controller without running time decay or timers.
  Future<Pou> seed(Pou pou) async {
    await controller.savePou(pou);
    notificationCalls.clear();
    clearInteractions(pouRepository);
    return controller.pou!;
  }

  Pou get pou => controller.pou!;
}
