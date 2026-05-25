import '../database.dart';

class EventsTable extends SupabaseTable<EventsRow> {
  @override
  String get tableName => 'events';

  @override
  EventsRow createRow(Map<String, dynamic> data) => EventsRow(data);
}

class EventsRow extends SupabaseDataRow {
  EventsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EventsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String get eventName => getField<String>('event_name')!;
  set eventName(String value) => setField<String>('event_name', value);

  String? get eventDescription => getField<String>('event_description');
  set eventDescription(String? value) =>
      setField<String>('event_description', value);

  String? get eventImageUrl => getField<String>('event_image_url');
  set eventImageUrl(String? value) =>
      setField<String>('event_image_url', value);

  String? get eventDate => getField<String>('event_date');
  set eventDate(String? value) => setField<String>('event_date', value);

  String? get eventTime => getField<String>('event_time');
  set eventTime(String? value) => setField<String>('event_time', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  String? get location => getField<String>('location');
  set location(String? value) => setField<String>('location', value);
}
