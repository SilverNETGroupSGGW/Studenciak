import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pou_student/screens/startup_error_screen.dart';

void main() {
  testWidgets('shows the error and retries once per tap', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      StartupErrorScreen(
        error: Exception('database is locked'),
        onRetry: () async => retries++,
      ),
    );

    expect(find.text('Nie udało się uruchomić gry'), findsOneWidget);
    expect(find.textContaining('database is locked'), findsOneWidget);

    await tester.tap(find.text('Spróbuj ponownie'));
    await tester.pump();

    expect(retries, 1);
    // Disabled while retrying, so a second tap does not start the game twice.
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });
}
