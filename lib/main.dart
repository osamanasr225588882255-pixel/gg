import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'core/database/app_database.dart';
import 'core/providers/app_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await AppDatabase.instance.initialize();
  runApp(ProviderScope(
    overrides: [dateOffsetProvider.overrideWith((ref) => prefs.getInt('date_offset') ?? 0)],
    child: const HijriCalendarApp(),
  ));
}
