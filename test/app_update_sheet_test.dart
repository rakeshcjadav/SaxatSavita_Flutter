import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saxatsavita_flutter/widgets/app_update_sheet.dart';

void main() {
  testWidgets('update sheet shows title, message, and actions', (tester) async {
    var laterTapped = false;
    var updateTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return TextButton(
                onPressed: () {
                  showAppUpdateSheet<void>(
                    context: context,
                    icon: Icons.system_update,
                    title: 'Update Available',
                    message: 'A new version is ready.',
                    actions: [
                      AppUpdateSheetAction(
                        label: 'Later',
                        onPressed: (sheetContext) {
                          laterTapped = true;
                          Navigator.of(sheetContext).pop();
                        },
                      ),
                      AppUpdateSheetAction(
                        label: 'Update Now',
                        filled: true,
                        onPressed: (sheetContext) {
                          updateTapped = true;
                          Navigator.of(sheetContext).pop();
                        },
                      ),
                    ],
                  );
                },
                child: const Text('Show'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    expect(find.text('Update Available'), findsOneWidget);
    expect(find.text('A new version is ready.'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);
    expect(find.text('Update Now'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(BottomSheet), findsOneWidget);

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();

    expect(laterTapped, isTrue);
    expect(updateTapped, isFalse);
    expect(find.text('Update Available'), findsNothing);
  });

  testWidgets('critical update sheet stays open when dismissed by barrier', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return TextButton(
                onPressed: () {
                  showAppUpdateSheet<void>(
                    context: context,
                    icon: Icons.system_update,
                    title: 'Update Available',
                    message: 'A new version is ready.',
                    detail: 'This update is required.',
                    dismissible: false,
                    actions: [
                      AppUpdateSheetAction(
                        label: 'Update Now',
                        filled: true,
                        onPressed: (sheetContext) {
                          Navigator.of(sheetContext).pop();
                        },
                      ),
                    ],
                  );
                },
                child: const Text('Show'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    expect(find.text('This update is required.'), findsOneWidget);
    expect(find.text('Later'), findsNothing);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.text('Update Available'), findsOneWidget);
  });
}
