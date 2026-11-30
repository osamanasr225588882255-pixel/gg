import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('حول التطبيق')), body: ListView(padding: const EdgeInsets.all(24), children: [
    const CircleAvatar(radius: 42, backgroundColor: AppTheme.emerald, child: Icon(Icons.nightlight_round, size: 42, color: AppTheme.gold)),
    const SizedBox(height: 18), const Center(child: Text('التقويم الهجري', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold))),
    const Center(child: Text('Hijri Calendar Pro', style: TextStyle(color: Colors.grey))),
    const SizedBox(height: 26), const Card(child: ListTile(leading: Icon(Icons.brush_outlined, color: AppTheme.gold), title: Text('تصميم التطبيق'), subtitle: Text('أسامة ناصر – أبو الباشا.'))),
    const SizedBox(height: 12), const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('أداة تقويم وتحويل محلية. تعتمد هذه النسخة على الحساب الهجري المدني، وليس على بيانات أم القرى أو إعلان رسمي لبداية الأشهر.'))),
    const SizedBox(height: 22), const Center(child: Text('تصميم التطبيق: أسامة ناصر – أبو الباشا.', style: TextStyle(fontWeight: FontWeight.w600))),
  ]));
}
