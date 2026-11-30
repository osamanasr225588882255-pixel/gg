import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/hijri_date.dart';
import '../core/providers/app_providers.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offset = ref.watch(dateOffsetProvider);
    final today = HijriDate.fromGregorian(DateTime.now().add(Duration(days: offset)));
    final now = DateTime.now();
    const weekdays = ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    return ListView(padding: const EdgeInsets.all(20), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('السَّلَامُ عَلَيْكُم', style: TextStyle(color: AppTheme.gold, fontWeight: FontWeight.w700)), SizedBox(height: 4), Text('التقويم الهجري', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))]),
        IconButton(tooltip: 'حول التطبيق', icon: const Icon(Icons.info_outline), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
      ]),
      const SizedBox(height: 24),
      Card(color: AppTheme.emerald, child: Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.nightlight_round, color: AppTheme.gold), SizedBox(width: 8), Text('التاريخ الهجري اليوم', style: TextStyle(color: Colors.white70))]),
        const SizedBox(height: 14), Text(today.formatted, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 8), Text('${weekdays[now.weekday - 1]} • ${now.day}/${now.month}/${now.year} م', style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 14), const Text('حساب مدني تقديري • ليس تقويم أم القرى', style: TextStyle(color: Colors.white60, fontSize: 12)),
      ]))),
      const SizedBox(height: 18),
      Card(child: ListTile(leading: const Icon(Icons.auto_awesome, color: AppTheme.gold), title: const Text('معلومة التقويم'), subtitle: Text('نحن في شهر ${today.monthName} من السنة ${today.year} هـ'), trailing: const Icon(Icons.chevron_left))),
      const SizedBox(height: 18), const Text('الوصول السريع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10), Wrap(spacing: 10, runSpacing: 10, children: [
        _Quick(label: 'التقويم الشهري', icon: Icons.calendar_month, onTap: () => DefaultTabController.of(context)),
        _Quick(label: 'حوّل تاريخاً', icon: Icons.swap_horiz, onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اختر تبويب التحويل من الشريط السفلي')))),
        _Quick(label: 'مناسباتي', icon: Icons.event_note, onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اختر تبويب مناسباتي من الشريط السفلي')))),
      ]),
      const SizedBox(height: 20),
      OutlinedButton.icon(onPressed: () => ref.read(dateOffsetProvider.notifier).state = 0, icon: const Icon(Icons.today), label: const Text('العودة إلى تاريخ اليوم')),
      const SizedBox(height: 12),
      const Text('مصدر التاريخ: تحويل هجري حسابي محلي، مع فرق التاريخ الذي تحدده في الإعدادات. قد يختلف عن التقويم الرسمي في بلدك.', style: TextStyle(fontSize: 12, color: Colors.grey)),
    ]);
  }
}
class _Quick extends StatelessWidget {
  const _Quick({required this.label, required this.icon, required this.onTap});
  final String label; final IconData icon; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ActionChip(avatar: Icon(icon, size: 18), label: Text(label), onPressed: onTap);
}
