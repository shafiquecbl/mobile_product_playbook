import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:starter_studio/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Mix times update the recipe and saving restores the plan', (
    tester,
  ) async {
    final store = SharedPreferencesAsync();
    await store.remove(app.savedPlanKey);
    await app.main();
    await tester.pumpAndSettle();
    expect(find.text('Feed ratio  1:4:4'), findsOneWidget);
    expect(find.text('90 g'), findsOneWidget);
    Future<void> capture(String name) async {
      final bytes = await binding.takeScreenshot(name);
      await File('${Directory.systemTemp.path}/$name.png').writeAsBytes(bytes);
    }

    await capture('plan-seven');
    await tester.tap(find.text('6:00 AM').first);
    await tester.pumpAndSettle();
    expect(find.text('50 g'), findsOneWidget);
    expect(find.text('Feed ratio  1:2:2'), findsOneWidget);
    expect(find.text('9 hours'), findsOneWidget);
    await tester.tap(find.text('8:00 AM').first);
    await tester.pumpAndSettle();
    expect(find.text('130 g'), findsOneWidget);
    expect(find.text('60 g'), findsNWidgets(2));
    expect(find.text('Feed ratio  1:6:6'), findsOneWidget);
    await capture('plan-eight');
    await tester.tap(find.text('Save overnight plan'));
    await tester.pumpAndSettle();
    expect(await store.getInt(app.savedPlanKey), 8);
    expect(find.text('Plan saved'), findsOneWidget);
    await tester.tap(find.text('7:00 AM').first);
    await tester.pumpAndSettle();
    expect(find.text('Save overnight plan'), findsOneWidget);
    expect(await store.getInt(app.savedPlanKey), 8);
    expect(tester.takeException(), isNull);
  });
}
