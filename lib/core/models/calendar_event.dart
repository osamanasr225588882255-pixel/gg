class CalendarEvent {
  final int? id;
  final String title;
  /// Gregorian date-only value in yyyy-MM-dd format.
  final String date;
  final String note;
  const CalendarEvent({this.id, required this.title, required this.date, this.note = ''});
  factory CalendarEvent.fromMap(Map<String, Object?> map) => CalendarEvent(
        id: map['id'] as int?, title: map['title'] as String,
        date: map['date'] as String, note: map['note'] as String? ?? '',
      );
  Map<String, Object?> toMap() => {'title': title, 'date': date, 'note': note};
}
