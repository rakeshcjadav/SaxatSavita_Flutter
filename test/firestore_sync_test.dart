import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/models/daily_quiz_model.dart';
import 'package:saxatsavita_flutter/models/kiran_quiz_model.dart';
import 'package:saxatsavita_flutter/services/daily_quiz_service.dart';
import 'package:saxatsavita_flutter/services/firestore_sync_cursor.dart';
import 'package:saxatsavita_flutter/services/kiran_quiz_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    KiranQuizService().clearMemoryCache();
    DailyQuizService().clearMemory();
  });

  test('sync cursor stays on an empty incremental read', () {
    expect(
      nextSyncCursorMs(previousMs: 50, documentUpdatedAtMs: const []),
      isNull,
    );
  });

  test('a full snapshot uses the newest server timestamp', () {
    expect(
      nextSyncCursorMs(
        previousMs: null,
        documentUpdatedAtMs: const [10, null, 40],
      ),
      40,
    );
  });

  test('a full snapshot without timestamps does not jump to device time', () {
    expect(
      nextSyncCursorMs(previousMs: null, documentUpdatedAtMs: const []),
      0,
    );
    expect(
      nextSyncCursorMs(
        previousMs: null,
        documentUpdatedAtMs: const [null, null],
      ),
      0,
    );
  });

  test('downloaded kiran quiz results are not uploaded again', () async {
    final remote = _kiranResult(score: 2);
    await KiranQuizService().mergeRemoteResults([remote]);

    expect(await KiranQuizService().pendingUploadResults(), isEmpty);
  });

  test('a newer local kiran quiz result stays pending', () async {
    final newer = _kiranResult(score: 4, completedAt: DateTime.utc(2026, 2, 2));
    SharedPreferences.setMockInitialValues({
      'quiz_results': jsonEncode([newer.toJson()]),
    });
    KiranQuizService().clearMemoryCache();

    await KiranQuizService().mergeRemoteResults([
      _kiranResult(score: 1, completedAt: DateTime.utc(2026, 1, 1)),
    ]);

    final pending = await KiranQuizService().pendingUploadResults();
    expect(pending.single.score, 4);
  });

  test('downloaded daily quiz results are not uploaded again', () async {
    final remote = _dailyResult();
    await DailyQuizService().mergeRemoteResults([remote]);

    expect(await DailyQuizService().pendingUploadResults(), isEmpty);
  });
}

KiranQuizResult _kiranResult({required int score, DateTime? completedAt}) {
  return KiranQuizResult(
    part: 1,
    kiranIndex: 4,
    score: score,
    total: 5,
    completedAt: completedAt ?? DateTime.utc(2026, 1, 1),
    pointsAwarded: score,
  );
}

DailyQuizResult _dailyResult() {
  return DailyQuizResult(
    dateKey: '2026-12-01',
    packId: '2026-12-01',
    score: 3,
    total: 5,
    completedAt: DateTime.utc(2026, 12, 1),
    pointsAwarded: 3,
  );
}
