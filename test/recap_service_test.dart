import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_model.dart';
import 'package:saxatsavita_flutter/models/kiran_quiz_model.dart';
import 'package:saxatsavita_flutter/models/reading_history_model.dart';
import 'package:saxatsavita_flutter/models/reading_plan_model.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/models/saved_suvichar.dart';
import 'package:saxatsavita_flutter/services/notification_ids.dart';
import 'package:saxatsavita_flutter/services/recap_service.dart';

ReadingHistory session({
  required DateTime at,
  int kiranIndex = 1,
  int partNumber = 1,
  int seconds = 120,
  String category = 'Morning Reading',
}) {
  return ReadingHistory(
    category: category,
    durationSeconds: seconds,
    kiranIndex: kiranIndex,
    partNumber: partNumber,
    createdAt: at,
  );
}

void main() {
  final november = RecapPeriod.month(year: 2026, month: 11);
  final year2026 = RecapPeriod.year(year: 2026);
  final now = DateTime(2026, 12, 15);

  test('month and year windows include the first and last day', () {
    expect(november.contains(DateTime(2026, 11, 1, 0, 1)), isTrue);
    expect(november.contains(DateTime(2026, 11, 30, 23, 59)), isTrue);
    expect(november.contains(DateTime(2026, 10, 31, 23, 59)), isFalse);
    expect(november.contains(DateTime(2026, 12, 1)), isFalse);
    expect(year2026.contains(DateTime(2026, 1, 1)), isTrue);
    expect(year2026.contains(DateTime(2026, 12, 31, 18)), isTrue);
    expect(year2026.contains(DateTime(2025, 12, 31)), isFalse);
  });

  test('payloads round-trip to the same period', () {
    expect(
      RecapPeriod.fromPayload('recap_month:2026-12'),
      RecapPeriod.month(year: 2026, month: 12),
    );
    expect(
      RecapPeriod.fromPayload('recap_year:2026'),
      RecapPeriod.year(year: 2026),
    );
    expect(RecapPeriod.fromPayload('daily_quiz'), isNull);
  });

  test('January defaults the year recap to the previous completed year', () {
    expect(
      RecapPeriod.defaultYear(DateTime(2027, 1, 4)),
      RecapPeriod.year(year: 2026),
    );
    expect(
      RecapPeriod.defaultYear(DateTime(2026, 12, 30)),
      RecapPeriod.year(year: 2026),
    );
    expect(
      RecapPeriod.defaultMonth(DateTime(2026, 12, 30)),
      RecapPeriod.month(year: 2026, month: 12),
    );
  });

  test('aggregates unique kirans, streak, quizzes, plans, and suvichars', () {
    final stats = RecapService.aggregate(
      period: november,
      now: now,
      history: [
        session(at: DateTime(2026, 11, 1, 8), kiranIndex: 4, seconds: 180),
        session(at: DateTime(2026, 11, 2, 8), kiranIndex: 4, seconds: 60),
        session(
          at: DateTime(2026, 11, 3, 19),
          kiranIndex: 8,
          partNumber: 2,
          seconds: 240,
          category: 'Evening Reading',
        ),
        session(at: DateTime(2026, 11, 5, 8), kiranIndex: 9, seconds: 90),
        session(at: DateTime(2026, 12, 1, 8), kiranIndex: 10, seconds: 90),
      ],
      dailyQuizResults: [
        DailyQuizResult(
          dateKey: '2026-11-01',
          packId: 'p1',
          score: 4,
          total: 5,
          completedAt: DateTime(2026, 11, 1, 9),
          pointsAwarded: 8,
        ),
        DailyQuizResult(
          dateKey: '2026-11-02',
          packId: 'p1',
          score: 5,
          total: 5,
          completedAt: DateTime(2026, 11, 2, 9),
          pointsAwarded: 12,
        ),
        DailyQuizResult(
          dateKey: '2026-10-31',
          packId: 'p1',
          score: 3,
          total: 5,
          completedAt: DateTime(2026, 10, 31, 9),
          pointsAwarded: 6,
        ),
      ],
      kiranQuizResults: [
        KiranQuizResult(
          part: 1,
          kiranIndex: 4,
          score: 5,
          total: 5,
          completedAt: DateTime(2026, 11, 4, 10),
          pointsAwarded: 10,
        ),
        KiranQuizResult(
          part: 1,
          kiranIndex: 5,
          score: 4,
          total: 5,
          completedAt: DateTime(2026, 12, 2, 10),
          pointsAwarded: 8,
        ),
      ],
      plans: [
        ReadingPlan(
          id: 'plan-1',
          title: 'Daily',
          description: '',
          type: ReadingPlanType.custom,
          targetSeconds: 60,
          targetKirans: 1,
          startDate: DateTime(2026, 11, 1),
          dailyProgress: const {'2026-11-02': 90, '2026-11-03': 20},
          dailyKirans: const {
            '2026-11-02': [4],
            '2026-11-03': [8],
          },
          createdAt: DateTime(2026, 11, 1),
          updatedAt: DateTime(2026, 11, 3),
        ),
      ],
      suvichars: [
        SavedSuvichar(
          id: 's1',
          createdAt: DateTime(2026, 11, 8),
          updatedAt: DateTime(2026, 11, 8),
          quote: 'quote',
        ),
        SavedSuvichar(
          id: 's2',
          createdAt: DateTime(2026, 12, 1),
          updatedAt: DateTime(2026, 12, 1),
          quote: 'later',
        ),
      ],
    );

    expect(stats.sessions, 4);
    expect(stats.uniqueKirans, 3);
    expect(stats.daysRead, 4);
    expect(stats.longestStreak, 3);
    expect(stats.totalMinutes, 9);
    expect(stats.mostReadKiranIndex, 4);
    expect(stats.mostReadPartNumber, 1);
    expect(stats.topPartNumber, 1);
    expect(stats.dailyQuizDays, 2);
    expect(stats.dailyQuizPoints, 20);
    expect(stats.dailyQuizBestStreak, 2);
    expect(stats.kiranQuizzesCompleted, 1);
    expect(stats.kiranQuizPoints, 10);
    expect(stats.planGoalDays, 1);
    expect(stats.suvicharsSaved, 1);
    expect(stats.isEmpty, isFalse);
    expect(stats.hasShareableActivity, isTrue);
  });

  test('an empty period stays empty', () {
    final stats = RecapService.aggregate(
      period: november,
      now: now,
      history: [session(at: DateTime(2026, 12, 2))],
      dailyQuizResults: const [],
      kiranQuizResults: const [],
      plans: const [],
      suvichars: const [],
    );
    expect(stats.isEmpty, isTrue);
    expect(stats.hasShareableActivity, isFalse);
    expect(stats.sessions, 0);
  });

  test('year recap includes every month in the year', () {
    final stats = RecapService.aggregate(
      period: year2026,
      now: now,
      history: [
        session(at: DateTime(2026, 1, 2), seconds: 60),
        session(at: DateTime(2026, 11, 2), seconds: 120),
        session(at: DateTime(2025, 12, 31), seconds: 300),
      ],
      dailyQuizResults: const [],
      kiranQuizResults: const [],
      plans: const [],
      suvichars: const [],
    );
    expect(stats.sessions, 2);
    expect(stats.totalMinutes, 3);
    expect(stats.daysRead, 2);
    expect(stats.bestMonth, 11);
    expect(stats.bestMonthMinutes, 2);
    expect(stats.firstKiranIndex, 1);
    expect(stats.lastKiranIndex, 1);
    expect(stats.topKirans, isNotEmpty);
    expect(stats.partSessions[1], 2);
    expect(stats.favoriteWeekday, isNotNull);
  });

  test('year recap ranks the kirans a reader returned to', () {
    final stats = RecapService.aggregate(
      period: year2026,
      now: now,
      history: [
        session(at: DateTime(2026, 3, 2, 8), kiranIndex: 4, seconds: 120),
        session(at: DateTime(2026, 3, 9, 8), kiranIndex: 4, seconds: 180),
        session(
          at: DateTime(2026, 4, 1, 19),
          kiranIndex: 8,
          partNumber: 2,
          seconds: 90,
          category: 'Evening Reading',
        ),
        session(at: DateTime(2026, 4, 2, 8), kiranIndex: 4, seconds: 60),
      ],
      dailyQuizResults: const [],
      kiranQuizResults: const [],
      plans: const [],
      suvichars: const [],
    );
    expect(stats.topKirans.first.kiranIndex, 4);
    expect(stats.topKirans.first.sessions, 3);
    expect(stats.mostReadCount, 3);
    expect(stats.firstPartNumber, 1);
    expect(stats.firstKiranIndex, 4);
    expect(stats.lastPartNumber, 1);
    expect(stats.lastKiranIndex, 4);
    expect(stats.topCategory, 'Morning Reading');
    expect(stats.partsExplored, 2);
    expect(stats.averageSessionMinutes, 2);
  });

  test('recap notification ids stay in their own ranges', () {
    final first = DateTime(2026, 12, 1);
    expect(
      recapMonthNotificationIdFor(first),
      isNot(recapYearNotificationIdFor(first)),
    );
    expect(
      recapMonthNotificationIdFor(first),
      isNot(dailyQuizNotificationIdFor(first)),
    );
    expect(recapMonthNotificationIdFor(first), greaterThanOrEqualTo(500000));
    expect(recapYearNotificationIdFor(first), greaterThanOrEqualTo(600000));
    expect(
      recapMonthNotificationIdFor(first),
      isNot(recapMonthNotificationIdFor(DateTime(2027, 1, 1))),
    );
  });
}
