import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';
import 'package:saxatsavita_flutter/models/recap_model.dart';
import 'package:saxatsavita_flutter/pages/recap_page.dart';

Widget _app(Widget child) {
  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('empty recap shows the empty state', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('en'));
    await tester.pumpWidget(_app(RecapEmptyView(l10n: l10n)));
    expect(find.text('No activity in this period'), findsOneWidget);
    expect(
      find.text(
        'Read a kiran or take a quiz, then come back to see your recap.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('populated month recap shows a shareable reading story', (
    tester,
  ) async {
    final stats = RecapStats(
      period: RecapPeriod.month(year: 2026, month: 11),
      sessions: 4,
      totalSeconds: 540,
      uniqueKirans: 3,
      daysRead: 4,
      longestStreak: 3,
      dailyMinutes: {DateTime(2026, 11, 1): 3, DateTime(2026, 11, 2): 6},
      topCategory: 'Evening Reading',
      topKirans: const [
        RecapKiranStat(partNumber: 1, kiranIndex: 4, sessions: 2, seconds: 240),
      ],
      partSessions: const {1: 4},
      favoriteWeekday: DateTime.sunday,
      firstPartNumber: 1,
      firstKiranIndex: 1,
      lastPartNumber: 1,
      lastKiranIndex: 4,
      dailyQuizDays: 2,
    );
    await tester.pumpWidget(
      _app(
        SingleChildScrollView(
          child: RecapStatsView(
            stats: stats,
            periodTitle: 'November 2026',
            shareKey: GlobalKey(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('November 2026'), findsWidgets);
    expect(find.text('Your month of reading'), findsOneWidget);
    expect(find.text('Reading in Diwali glow'), findsOneWidget);
    expect(find.text('You are an evening reader'), findsWidgets);
    expect(find.text('The kiran you returned to'), findsWidgets);
    expect(find.text('Your month in days'), findsOneWidget);
    expect(find.text('Sessions'), findsNothing);
  });

  testWidgets('each month recap uses its own mood', (tester) async {
    Future<void> pumpMonth(int month, String title) async {
      final stats = RecapStats(
        period: RecapPeriod.month(year: 2026, month: month),
        sessions: 2,
        totalSeconds: 180,
        uniqueKirans: 2,
        daysRead: 2,
        longestStreak: 2,
        dailyMinutes: {DateTime(2026, month, 1): 3},
        topCategory: 'Morning Reading',
      );
      await tester.pumpWidget(
        _app(
          SingleChildScrollView(
            child: RecapStatsView(
              stats: stats,
              periodTitle: title,
              shareKey: GlobalKey(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    await pumpMonth(1, 'January 2026');
    expect(find.text('A new year of reading'), findsOneWidget);
    await pumpMonth(12, 'December 2026');
    expect(find.text('Closing the year with kirans'), findsOneWidget);
    expect(find.text('A new year of reading'), findsNothing);
  });

  testWidgets('year recap shows a shareable reading story', (tester) async {
    final stats = RecapStats(
      period: RecapPeriod.year(year: 2026),
      sessions: 8,
      totalSeconds: 2400,
      uniqueKirans: 5,
      daysRead: 6,
      longestStreak: 4,
      dailyMinutes: {DateTime(2026, 1, 2): 8, DateTime(2026, 11, 2): 12},
      topCategory: 'Morning Reading',
      topKirans: const [
        RecapKiranStat(partNumber: 1, kiranIndex: 4, sessions: 3, seconds: 540),
      ],
      partSessions: const {1: 5, 2: 3},
      bestMonth: 11,
      favoriteWeekday: DateTime.monday,
      firstPartNumber: 1,
      firstKiranIndex: 1,
      lastPartNumber: 2,
      lastKiranIndex: 8,
      dailyQuizDays: 2,
      kiranQuizzesCompleted: 1,
      suvicharsSaved: 1,
    );
    await tester.pumpWidget(
      _app(
        SingleChildScrollView(
          child: RecapStatsView(
            stats: stats,
            periodTitle: '2026',
            shareKey: GlobalKey(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2026'), findsWidgets);
    expect(find.text('Your year of reading'), findsOneWidget);
    expect(find.text('You are a morning reader'), findsWidgets);
    expect(find.text('Your reading style'), findsOneWidget);
    expect(find.text('The kiran you returned to'), findsWidgets);
    expect(find.text('Kirans that stayed with you'), findsOneWidget);
    expect(find.text('Your year in months'), findsOneWidget);
    expect(find.text('Sessions'), findsNothing);
  });
}
