import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();
    const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings = InitializationSettings(android: androidInit);

    await _notificationsPlugin.initialize(
      settings: initSettings,
    );

    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidImplementation?.requestNotificationsPermission();
    await androidImplementation?.requestExactAlarmsPermission();
  }

  /*static Future<void> showTestNotification() async {
    await _notificationsPlugin.show(
      id: 999,
      title: 'Test powiadomień',
      body: 'OK',
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'student_health_channel',
          'Powiadomienia',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }*/

  static Future<void> _scheduleGenericNotification({
    required int id,
    required String title,
    required String body,
    required Duration delay,
  }) async {
    if (delay.inSeconds <= 0) return;
    final scheduledDate = tz.TZDateTime.now(tz.local).add(delay);

    await _notificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'student_health_channel',
          'Powiadomienia o zdrowiu',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> scheduleEnergyNotification(int currentEnergy) async {
    final delay = currentEnergy == 0
        ? const Duration(seconds: 30)
        : Duration(minutes: currentEnergy) + const Duration(hours: 24);
    await _scheduleGenericNotification(
      id: 1,
      title: 'Zagrożenie',
      body: 'Po 24 godzinach braku snu następują zmiany w mózgu. Połóż studenta spać.',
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

  static Future<void> scheduleHappinessNotification(int currentHappiness) async {
    final delay = currentHappiness <= 5
        ? const Duration(minutes: 5)
        : Duration(minutes: currentHappiness);

    await _scheduleGenericNotification(
      id: 3,
      title: '"Nie, nie jest ok"',
      body: 'Student jest przygnębiony od jakiegoś czasu. Znasz sposoby na zmianę tego stanu...',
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

  final title = currentWeight <= 40 ? 'Krytyczna masa ciała' : 'Student ma niedowagę';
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

  static Future<void> cancelEnergyNotification() async => await _notificationsPlugin.cancel(id: 1);
  static Future<void> cancelHungerNotification() async => await _notificationsPlugin.cancel(id: 2);
  static Future<void> cancelHappinessNotification() async => await _notificationsPlugin.cancel(id: 3);
  static Future<void> cancelHealthNotification() async => await _notificationsPlugin.cancel(id: 4);
  static Future<void> cancelWeightNotification() async => await _notificationsPlugin.cancel(id: 5);
//cancellation XYZNotification
}