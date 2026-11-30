import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/database/app_database.dart';
import '../core/hijri_date.dart';
import '../core/models/calendar_event.dart';
import '../core/providers/app_providers.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    return Scaffold(backgroundColor: Colors.transparent, appBar: AppBar(title: const Text('مناسباتي الشخصية'), automaticallyImplyLeading: false, actions: [IconButton(tooltip: 'إضافة مناسبة', onPressed: () => _edit(context, ref), icon: const Icon(Icons.add_circle_outline))]),
      body: events.when(data: (items) => items.isEmpty ? const Center(child: Padding(padding: EdgeInsets.all(28), child: Text('لا توجد مناسبات محفوظة. أضف مناسبة شخصية لتظهر هنا.', textAlign: TextAlign.center))) : ListView.builder(padding: const EdgeInsets.all(14), itemCount: items.length, itemBuilder: (context, i) { final e = items[i]; final d = DateTime.parse(e.date); final h = HijriDate.fromGregorian(d); return Card(child: ListTile(leading: const Icon(Icons.event, color: Colors.amber), title: Text(e.title), subtitle: Text('${d.day}/${d.month}/${d.year} م • ${h.formatted}${e.note.isEmpty ? '' : '\n${e.note}'}'), isThreeLine: e.note.isNotEmpty, onTap: () => _edit(context, ref, existing: e), trailing: IconButton(tooltip: 'حذف المناسبة', icon: const Icon(Icons.delete_outline), onPressed: () async { await AppDatabase.instance.deleteEvent(e.id!); ref.invalidate(eventsProvider); }))); }),
      loading: () => const Center(child: CircularProgressIndicator()), error: (e, _) => Center(child: Text('تعذر تحميل المناسبات: $e'))),
      floatingActionButton: FloatingActionButton(onPressed: () => _edit(context, ref), child: const Icon(Icons.add)));
  }
  static Future<void> _edit(BuildContext context, WidgetRef ref, {CalendarEvent? existing}) async {
    final title = TextEditingController(text: existing?.title ?? ''); final note = TextEditingController(text: existing?.note ?? '');
    DateTime date = existing == null ? DateTime.now() : DateTime.parse(existing.date);
    await showDialog<void>(context: context, builder: (dialogContext) => StatefulBuilder(builder: (context, setState) => AlertDialog(title: Text(existing == null ? 'إضافة مناسبة' : 'تعديل المناسبة'), content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: title, decoration: const InputDecoration(labelText: 'اسم المناسبة')), TextField(controller: note, decoration: const InputDecoration(labelText: 'ملاحظة')), TextButton.icon(onPressed: () async { final selected = await showDatePicker(context: context, initialDate: date, firstDate: DateTime(1900), lastDate: DateTime(2100)); if (selected != null) setState(() => date = selected); }, icon: const Icon(Icons.calendar_today), label: Text('${date.day}/${date.month}/${date.year}'))])), actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')), FilledButton(onPressed: () async { if (title.text.trim().isEmpty) return; final dateString = '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}'; await AppDatabase.instance.saveEvent(CalendarEvent(id: existing?.id, title: title.text.trim(), date: dateString, note: note.text.trim())); ref.invalidate(eventsProvider); if (dialogContext.mounted) Navigator.pop(dialogContext); }, child: const Text('حفظ'))]));
    title.dispose(); note.dispose();
  }
}
