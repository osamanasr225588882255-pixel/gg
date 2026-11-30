import 'package:flutter/material.dart';
import '../core/hijri_date.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});
  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}
class _ConverterScreenState extends State<ConverterScreen> {
  DateTime selected = DateTime.now();
  final year = TextEditingController(); final month = TextEditingController(); final day = TextEditingController();
  String? reverseResult; String? error;
  @override
  void dispose() { year.dispose(); month.dispose(); day.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final converted = HijriDate.fromGregorian(selected);
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('محول التاريخ', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16), Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('من الميلادي إلى الهجري', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 8), Text('التاريخ الميلادي: ${selected.day}/${selected.month}/${selected.year}'),
        Text('الهجري الحسابي: ${converted.formatted}', style: const TextStyle(fontSize: 19)),
        const SizedBox(height: 8), FilledButton.icon(onPressed: () async { final value = await showDatePicker(context: context, initialDate: selected, firstDate: DateTime(1900), lastDate: DateTime(2100), locale: const Locale('ar')); if (value != null) setState(() => selected = value); }, icon: const Icon(Icons.date_range), label: const Text('اختر تاريخاً ميلادياً')),
      ]))),
      const SizedBox(height: 12), Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('من الهجري الحسابي إلى الميلادي', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 12), Row(children: [Expanded(child: TextField(controller: day, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'اليوم'))), const SizedBox(width: 8), Expanded(child: TextField(controller: month, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'الشهر'))), const SizedBox(width: 8), Expanded(flex: 2, child: TextField(controller: year, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'السنة هـ')))]),
        const SizedBox(height: 10), FilledButton(onPressed: () { final y = int.tryParse(year.text); final m = int.tryParse(month.text); final d = int.tryParse(day.text); setState(() { error = null; reverseResult = null; if (y == null || m == null || d == null || y < 1 || m < 1 || m > 12 || d < 1 || d > HijriDate.monthLength(y, m)) { error = 'أدخل تاريخاً صحيحاً ضمن أيام الشهر.'; } else { final g = HijriDate(y, m, d).toGregorian(); reverseResult = '${g.day}/${g.month}/${g.year} م'; } }); }, child: const Text('حوّل إلى الميلادي')),
        if (error != null) Text(error!, style: const TextStyle(color: Colors.red)), if (reverseResult != null) Text('الموافق: $reverseResult', style: const TextStyle(fontWeight: FontWeight.bold)),
      ]))),
      const SizedBox(height: 12), const Text('التحويل مدني حسابي وقد يختلف عن أم القرى والرؤية المحلية. لا تستخدمه لإثبات بداية شهر رسمي.', style: TextStyle(color: Colors.grey, fontSize: 12)),
    ]);
  }
}
