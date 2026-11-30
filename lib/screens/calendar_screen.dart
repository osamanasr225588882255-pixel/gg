import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/hijri_date.dart';
import '../core/providers/app_providers.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}
class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late HijriDate shown;
  @override
  void initState() { super.initState(); shown = HijriDate.fromGregorian(DateTime.now()); }
  @override
  Widget build(BuildContext context) {
    final offset = ref.watch(dateOffsetProvider);
    final length = HijriDate.monthLength(shown.year, shown.month);
    final first = HijriDate(shown.year, shown.month, 1).toGregorian();
    final leading = (first.weekday + 6) % 7;
    final today = HijriDate.fromGregorian(DateTime.now().add(Duration(days: offset)));
    const weekdays = ['اث', 'ثل', 'أر', 'خم', 'جم', 'سب', 'أح'];
    return ListView(padding: const EdgeInsets.all(18), children: [
      const Text('التقويم الشهري', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      Card(child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        IconButton(onPressed: () => setState(() => shown = shown.addMonths(-1)), icon: const Icon(Icons.chevron_right)),
        Text('${shown.monthName} ${shown.year} هـ', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        IconButton(onPressed: () => setState(() => shown = shown.addMonths(1)), icon: const Icon(Icons.chevron_left)),
      ]))),
      const SizedBox(height: 10),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 7, childAspectRatio: 1.02, children: [
        ...weekdays.map((d) => Center(child: Text(d, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.gold)))),
        ...List.generate(leading, (_) => const SizedBox.shrink()),
        ...List.generate(length, (i) {
          final day = i + 1;
          final selected = shown.year == today.year && shown.month == today.month && day == today.day;
          final date = HijriDate(shown.year, shown.month, day).toGregorian();
          return InkWell(onTap: () => showDialog<void>(context: context, builder: (context) => AlertDialog(title: Text(HijriDate(shown.year, shown.month, day).formatted), content: Text('الموافق ${date.day}/${date.month}/${date.year} م\n${(date.weekday + 6) % 7 == 4 ? 'يوم الجمعة' : 'تاريخ محسوب مدنياً'}'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إغلاق'))]), child: Container(margin: const EdgeInsets.all(3), decoration: BoxDecoration(color: selected ? AppTheme.emerald : null, borderRadius: BorderRadius.circular(12), border: date.weekday == DateTime.friday ? Border.all(color: AppTheme.gold) : null), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('$day', style: TextStyle(fontWeight: FontWeight.bold, color: selected ? Colors.white : null)), Text('${date.day}/${date.month}', style: TextStyle(fontSize: 9, color: selected ? Colors.white70 : Colors.grey))])));
        }),
      ]),
      const SizedBox(height: 12),
      const Text('انقر على يوم لعرض التاريخ الميلادي المقابل. الإطار الذهبي يميّز الجمعة.', style: TextStyle(color: Colors.grey, fontSize: 12)),
      const SizedBox(height: 14),
      OutlinedButton.icon(onPressed: () => setState(() => shown = HijriDate.fromGregorian(DateTime.now())), icon: const Icon(Icons.today), label: const Text('الشهر الحالي')),
    ]);
  }
}
