import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/services/notification_ids.dart';
import 'package:saxatsavita_flutter/services/notification_inbox_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final today = DateTime(2026, 12, 4, 19);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    NotificationInboxService().reset();
  });

  test('a notification stays for the calendar week and then leaves', () {
    expect(
      notificationIsFromLastWeek(DateTime(2026, 11, 28, 8), today),
      isTrue,
    );
    expect(notificationIsFromLastWeek(DateTime(2026, 12, 4, 8), today), isTrue);
    expect(
      notificationIsFromLastWeek(DateTime(2026, 11, 27, 23), today),
      isFalse,
    );
  });

  test('each day keeps its own tray id', () {
    final friday = DateTime(2026, 12, 4);
    final thursday = DateTime(2026, 12, 3);
    expect(
      dailyQuizNotificationIdFor(friday),
      isNot(dailyQuizNotificationIdFor(thursday)),
    );
    expect(
      dailyQuizNotificationIdFor(friday),
      isNot(legacyDailyQuizNotificationId),
    );
    expect(
      readingPlanReminderIdFor(friday, 0),
      isNot(readingPlanReminderIdFor(friday, 1)),
    );
    expect(
      notificationDaysPastTrayRetention(today).first,
      DateTime(2026, 11, 27),
    );
  });

  test('the inbox keeps a week of notifications', () async {
    final inbox = NotificationInboxService();
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day, 8);
    await inbox.record(title: 'Today', body: 'quiz', receivedAt: day);
    await inbox.record(
      title: 'Oldest kept',
      body: 'quiz',
      receivedAt: day.subtract(const Duration(days: 6)),
    );
    await inbox.record(
      title: 'Too old',
      body: 'quiz',
      receivedAt: day.subtract(const Duration(days: 7)),
    );

    expect(inbox.items.map((item) => item.title), ['Oldest kept', 'Today']);
  });

  test('a busy week is not cut off at 50 notifications', () async {
    final inbox = NotificationInboxService();
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day, 8);
    for (var i = 0; i < 51; i++) {
      await inbox.record(title: 'Notice $i', body: 'body', receivedAt: day);
    }

    expect(inbox.count, 51);
  });
}
