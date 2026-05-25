import '/backend/sqlite/queries/sqlite_row.dart';
import 'package:sqflite/sqflite.dart';

Future<List<T>> _readQuery<T>(
  Database database,
  String query,
  T Function(Map<String, dynamic>) create,
) =>
    database.rawQuery(query).then((r) => r.map((e) => create(e)).toList());

/// BEGIN GETEVENTSDATA
Future<List<GetEventsDataRow>> performGetEventsData(
  Database database,
) {
  final query = '''
SELECT id, title, date, time, location, category, banner_url, price FROM Events;
''';
  return _readQuery(database, query, (d) => GetEventsDataRow(d));
}

class GetEventsDataRow extends SqliteRow {
  GetEventsDataRow(Map<String, dynamic> data) : super(data);

  int get id => data['id'] as int;
  String? get title => data['title'] as String?;
  String? get date => data['date'] as String?;
  String? get time => data['time'] as String?;
  String? get location => data['location'] as String?;
  String? get category => data['category'] as String?;
  String? get bannerUrl => data['banner_url'] as String?;
  String? get price => data['price'] as String?;
}

/// END GETEVENTSDATA

/// BEGIN EXECUTESQL
Future<List<ExecuteSQLRow>> performExecuteSQL(
  Database database,
) {
  final query = '''
SELECT 1;
''';
  return _readQuery(database, query, (d) => ExecuteSQLRow(d));
}

class ExecuteSQLRow extends SqliteRow {
  ExecuteSQLRow(Map<String, dynamic> data) : super(data);
}

/// END EXECUTESQL

/// BEGIN GETPROJECTS
Future<List<GetProjectsRow>> performGetProjects(
  Database database,
) {
  final query = '''
SELECT *,
       json_extract(status, '\$.data.attributes.name') AS status_name
FROM projects;
''';
  return _readQuery(database, query, (d) => GetProjectsRow(d));
}

class GetProjectsRow extends SqliteRow {
  GetProjectsRow(Map<String, dynamic> data) : super(data);

  int? get id => data['id'] as int?;
  String? get name => data['name'] as String?;
  String? get objectives => data['objectives'] as String?;
  String? get startDate => data['startDate'] as String?;
  String? get endDate => data['endDate'] as String?;
  String? get clientName => data['clientName'] as String?;
  String? get budget => data['budget'] as String?;
  String? get knownIssues => data['knownIssues'] as String?;
  String? get dependencies => data['dependencies'] as String?;
  String? get comments => data['comments'] as String?;
  String? get statusName => data['status_name'] as String?;
  String? get summary => data['summary'] as String?;
}

/// END GETPROJECTS
