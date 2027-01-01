import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

import '../../domain/entities/medicine_entity.dart';
import '../../domain/services/medicine_alarm_scheduler.dart';

class LocalMedicineAlarmScheduler implements MedicineAlarmScheduler {
  LocalMedicineAlarmScheduler()
    : _notifications = FlutterLocalNotificationsPlugin();

  static const _channelId = 'medicine_alarms';
  static const _channelName = 'Medicine alarms';
  static const _channelDescription =
      'Daily sound and notification reminders for your medicines.';
  static const _testNotificationId = 0;

  final FlutterLocalNotificationsPlugin _notifications;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) return;

    timezone_data.initializeTimeZones();
    final localTimezone = await FlutterTimezone.getLocalTimezone();
    timezone.setLocalLocation(timezone.getLocation(localTimezone.identifier));

    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
        defaultPresentAlert: true,
        defaultPresentSound: true,
        defaultPresentBanner: true,
        defaultPresentList: true,
      ),
    );

    await _notifications.initialize(settings: initializationSettings);
    _initialized = true;
  }

  @override
  Future<void> schedule(MedicineEntity medicine) async {
    _ensureInitialized();
    try {
      await _requestNotificationPermission();

      final android = _androidPlugin;
      var scheduleMode = AndroidScheduleMode.inexactAllowWhileIdle;
      if (android != null) {
        var exactAllowed = await android.canScheduleExactNotifications();
        if (exactAllowed == false) {
          await android.requestExactAlarmsPermission();
          exactAllowed = await android.canScheduleExactNotifications();
        }
        if (exactAllowed == true) {
          scheduleMode = AndroidScheduleMode.exactAllowWhileIdle;
        }
      }

      final now = timezone.TZDateTime.now(timezone.local);
      final parsedTime = _parseTime(medicine.time);
      final hour = medicine.alarmHour ?? parsedTime.$1;
      final minute = medicine.alarmMinute ?? parsedTime.$2;
      var scheduledDate = timezone.TZDateTime(
        timezone.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );
      if (!scheduledDate.isAfter(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      await _notifications.zonedSchedule(
        id: _notificationId(medicine.id),
        title: 'Medicine reminder',
        body: 'Time to take ${medicine.name} (${medicine.dose}).',
        scheduledDate: scheduledDate,
        notificationDetails: _notificationDetails,
        androidScheduleMode: scheduleMode,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: medicine.id,
      );
    } on PlatformException catch (error) {
      throw MedicineAlarmException(
        'Could not schedule the medicine alarm: '
        '${error.message ?? error.code}.',
      );
    }
  }

  @override
  Future<void> cancel(MedicineEntity medicine) async {
    _ensureInitialized();
    try {
      await _notifications.cancel(id: _notificationId(medicine.id));
    } on PlatformException catch (error) {
      throw MedicineAlarmException(
        'Could not cancel the medicine alarm: '
        '${error.message ?? error.code}.',
      );
    }
  }

  @override
  Future<void> showTestNotification() async {
    _ensureInitialized();
    try {
      await _requestNotificationPermission();
      await _notifications.show(
        id: _testNotificationId,
        title: 'MediCare alarm test',
        body: 'Notifications and sound are working.',
        notificationDetails: _notificationDetails,
      );
    } on PlatformException catch (error) {
      throw MedicineAlarmException(
        'Could not send the test notification: '
        '${error.message ?? error.code}.',
      );
    }
  }

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin => _notifications
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  NotificationDetails get _notificationDetails => const NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      category: AndroidNotificationCategory.alarm,
    ),
    iOS: DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
      presentBanner: true,
      presentList: true,
    ),
  );

  Future<void> _requestNotificationPermission() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final android = _androidPlugin;
      final enabled = await android?.areNotificationsEnabled();
      if (enabled == true) return;

      final granted = await android?.requestNotificationsPermission();
      if (granted != true) {
        throw const MedicineAlarmPermissionException(
          'Allow notifications for MediCare to receive medicine alarms.',
        );
      }
      return;
    }

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final ios = _notifications
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      final granted = await ios?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      if (granted != true) {
        throw const MedicineAlarmPermissionException(
          'Allow notifications for MediCare to receive medicine alarms.',
        );
      }
    }
  }

  void _ensureInitialized() {
    if (!_initialized) {
      throw StateError('Medicine alarm scheduler has not been initialized.');
    }
  }

  static int _notificationId(String medicineId) {
    var hash = 0x811c9dc5;
    for (final codeUnit in medicineId.codeUnits) {
      hash = ((hash ^ codeUnit) * 0x01000193) & 0x7fffffff;
    }
    return hash == _testNotificationId ? 1 : hash;
  }

  static (int, int) _parseTime(String value) {
    final match = RegExp(r'^(\d{1,2}):(\d{2})(?:\s*([AaPp][Mm]))?$')
        .firstMatch(value.trim());
    if (match == null) {
      throw FormatException('Invalid medicine reminder time: $value');
    }

    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final period = match.group(3)?.toUpperCase();
    if (minute > 59 || hour > 23) {
      throw FormatException('Invalid medicine reminder time: $value');
    }
    if (period != null) {
      if (hour < 1 || hour > 12) {
        throw FormatException('Invalid medicine reminder time: $value');
      }
      hour = hour % 12 + (period == 'PM' ? 12 : 0);
    }
    return (hour, minute);
  }
}
