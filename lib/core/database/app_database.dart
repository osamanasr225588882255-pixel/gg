import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/calendar_event.dart';

class AppDatabase {
  AppDatabase._();
  static final instance = AppDatabase._();
  Database? _db;
  Future<void> initialize() async {
    final file = p.join(await getDatabasesPath(), 'hijri_calendar_pro.db');
    _db = await openDatabase(file, version: 1, onCreate: (db, version) async {
      await db.execute('CREATE TABLE events (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, date TEXT NOT NULL, note TEXT NOT NULL DEFAULT "")');
      await db.execute('CREATE INDEX events_date_idx ON events(date)');
    });
  }
  Database get db => _db ?? (throw StateError('Database not initialized'));
  Future<List<CalendarEvent>> allEvents() async {
    final rows = await db.query('events', orderBy: 'date ASC');
    return rows.map(CalendarEvent.fromMap).toList();
  }
  Future<void> saveEvent(CalendarEvent event) async {
    if (event.id == null) {
      await db.insert('events', event.toMap());
    } else {
      await db.update('events', event.toMap(), where: 'id = ?', whereArgs: [event.id]);
    }
  }
  Future<void> deleteEvent(int id) async => db.delete('events', where: 'id = ?', whereArgs: [id]);
}
