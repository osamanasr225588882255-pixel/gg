import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/providers/app_providers.dart';
import 'about_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offset = ref.watch(dateOffsetProvider);
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('الإعدادات', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Card(child: Column(children: [
        ListTile(leading: const Icon(Icons.tune), title: const Text('فرق التاريخ الهجري'), subtitle: Text('$offset يوم'), trailing: DropdownButton<int>(value: offset, items: List.generate(5, (i) => i - 2).map((v) => DropdownMenuItem(value: v, child: Text(v > 0 ? '+$v' : '$v'))).toList(), onChanged: (v) async { if (v == null) return; ref.read(dateOffsetProvider.notifier).state = v; final prefs = await SharedPreferences.getInstance(); await prefs.setInt('date_offset', v); })),
        const ListTile(leading: Icon(Icons.calculate_outlined), title: Text('طريقة الحساب'), subtitle: Text('التقويم الهجري الحسابي المدني (ليس أم القرى)')),
        const ListTile(leading: Icon(Icons.language), title: Text('اللغة والاتجاه'), subtitle: Text('العربية • من اليمين إلى اليسار')),
        ListTile(leading: const Icon(Icons.info_outline), title: const Text('حول التطبيق'), trailing: const Icon(Icons.chevron_left), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()))),
      ])),
      const SizedBox(height: 12), const Text('التاريخ المحسوب قد يختلف عن التقويم المعتمد في بلدك. لا يتصل التطبيق بخدمة مزامنة أو مصدر تقويم رسمي.', style: TextStyle(color: Colors.grey, fontSize: 12)),
    ]);
  }
}
