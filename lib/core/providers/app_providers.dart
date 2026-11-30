import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';
import '../models/calendar_event.dart';

final dateOffsetProvider = StateProvider<int>((ref) => 0);
final eventsProvider = FutureProvider<List<CalendarEvent>>((ref) => AppDatabase.instance.allEvents());
