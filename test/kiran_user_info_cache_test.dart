import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/models/kiranuserinfo_model.dart';
import 'package:saxatsavita_flutter/services/kiranuser_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    KiranUserService().clearMemory();
  });

  test(
    'saved kiran progress is restored without another full download',
    () async {
      const uid = 'user-1';
      final service = KiranUserService();
      service.insertKiranUserInfoList([
        KiranUserInfo(
          kiranIndex: 4,
          listIndex: 3,
          partNumber: 1,
          readCount: 2,
          progress: 40,
        ),
      ]);
      await service.persist(uid);
      service.clearMemory();

      await KiranUserService().restoreFromDisk(uid);

      expect(KiranUserService().getKiranUserInfo(4).readCount, 2);
      expect(KiranUserService().getKiranUserInfo(4).progress, 40);
      expect(KiranUserService().getKiranUserInfo(1).readCount, 0);
    },
  );

  test(
    'sync cursor is kept only after the saved progress is committed',
    () async {
      const uid = 'user-1';
      final service = KiranUserService();
      service.stageSyncCursor(1234);

      expect(await service.syncCursor(uid), isNull);

      await service.commitSyncCursor(uid);

      expect(await service.syncCursor(uid), 1234);
    },
  );

  test('restoring another account replaces the previous progress', () async {
    final service = KiranUserService();
    service.insertKiranUserInfoList([
      KiranUserInfo(
        kiranIndex: 4,
        listIndex: 3,
        partNumber: 1,
        readCount: 2,
        progress: 40,
      ),
    ]);
    await service.persist('user-1');
    service.clearMemory();

    service.insertKiranUserInfoList([
      KiranUserInfo(
        kiranIndex: 8,
        listIndex: 7,
        partNumber: 1,
        readCount: 5,
        progress: 10,
      ),
    ]);
    await service.persist('user-2');
    service.clearMemory();

    await service.restoreFromDisk('user-1');
    expect(service.getKiranUserInfo(4).readCount, 2);

    await service.restoreFromDisk('user-2');
    expect(service.getKiranUserInfo(4).readCount, 0);
    expect(service.getKiranUserInfo(8).readCount, 5);
  });
}
