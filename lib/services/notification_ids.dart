/// How long a delivered notification stays in the shade and the in-app list.
const Duration notificationTrayRetention = Duration(days: 7);

const int legacyDailyQuizNotificationId = 7001;
const int legacyReadingPlanReminderIdBase = 72100;
const int readingPlanMaxReminders = 6;
const int readingPlanHorizonDays = 14;
const int legacyReadingPlanWeeklyReviewId = 73001;

const int _dailyQuizIdBase = 100000;
const int _readingPlanIdBase = 200000;
const int _weeklyReviewIdBase = 300000;
const int _shownReadingPlanIdBase = 400000;

final DateTime _notificationEpoch = DateTime.utc(2020, 1, 1);

int notificationDayIndex(DateTime day) {
  final date = DateTime.utc(day.year, day.month, day.day);
  return date.difference(_notificationEpoch).inDays;
}

int dailyQuizNotificationIdFor(DateTime day) =>
    _dailyQuizIdBase + notificationDayIndex(day);

int readingPlanReminderIdFor(DateTime day, int reminderIndex) =>
    _readingPlanIdBase +
    notificationDayIndex(day) * readingPlanMaxReminders +
    reminderIndex;

int readingPlanWeeklyReviewIdFor(DateTime day) =>
    _weeklyReviewIdBase + notificationDayIndex(day);

int shownReadingPlanNotificationIdFor(DateTime day) =>
    _shownReadingPlanIdBase + notificationDayIndex(day);

/// Today and the previous six calendar days stay. Older days are retired.
bool notificationIsFromLastWeek(DateTime receivedAt, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final oldest = today.subtract(const Duration(days: 6));
  final local = receivedAt.toLocal();
  final day = DateTime(local.year, local.month, local.day);
  return !day.isBefore(oldest);
}

/// Calendar days whose notifications should leave the shade.
List<DateTime> notificationDaysPastTrayRetention(
  DateTime now, {
  int lookbackDays = 21,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final newestRetired = today.subtract(notificationTrayRetention);
  return [
    for (var i = 0; i < lookbackDays; i++)
      newestRetired.subtract(Duration(days: i)),
  ];
}
