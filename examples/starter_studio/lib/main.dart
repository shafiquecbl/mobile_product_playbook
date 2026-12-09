import 'package:shared_preferences/shared_preferences.dart';
import 'package:soft_ui_flutter/material.dart';
import 'package:soft_ui_flutter/soft_ui_flutter.dart';

import 'morning_slot.dart';
import 'overnight_page.dart';

const savedPlanKey = 'starter_studio.mix_hour';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = SharedPreferencesAsync();
  MorningSlot? saved;
  var readFailed = false;
  try {
    final hour = await store.getInt(savedPlanKey);
    saved = MorningSlot.values.where((slot) => slot.hour == hour).firstOrNull;
  } catch (_) {
    readFailed = true;
  }
  runApp(
    MaterialApp(
      title: 'Starter Studio',
      debugShowCheckedModeBanner: false,
      theme: SoftSurfaceTheme.light(
        settings: ThemeSettings(seedColor: const Color(0xff934427)),
      ),
      home: OvernightPage(
        initial: saved,
        readFailed: readFailed,
        save: (slot) => store.setInt(savedPlanKey, slot.hour),
      ),
    ),
  );
}
