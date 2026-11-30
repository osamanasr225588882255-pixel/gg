import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'calendar_screen.dart';
import 'converter_screen.dart';
import 'events_screen.dart';
import 'home_screen.dart';
import 'settings_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});
  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}
class _MainShellState extends ConsumerState<MainShell> {
  int index = 0;
  final pages = const [HomeScreen(), CalendarScreen(), ConverterScreen(), EventsScreen(), SettingsScreen()];
  final labels = const ['الرئيسية', 'التقويم', 'التحويل', 'مناسباتي', 'الإعدادات'];
  final icons = const [Icons.home_rounded, Icons.calendar_month_rounded, Icons.swap_horiz_rounded, Icons.event_note_rounded, Icons.settings_rounded];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: IndexedStack(index: index, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (value) => setState(() => index = value),
          destinations: List.generate(labels.length, (i) => NavigationDestination(icon: Icon(icons[i]), label: labels[i])),
        ),
      );
}
