import 'package:sqflite/sqflite.dart';

/// BEGIN INSERTEVENTSFROMAPI
Future performInsertEventsFromAPI(
  Database database, {
  int? id,
  String? title,
  String? date,
  String? time,
  String? location,
  String? category,
  String? banner,
  String? price,
}) {
  final query = '''
INSERT OR REPLACE INTO Events (
  id,
  title,
  date,
  time,
  location,
  category,
  banner_url,
  price
) VALUES (
  ${id},
  '${title}',
  '${date}',
  '${time}',
  '${location}',
  '${category}',
  '${banner}',
  '${price}'
);
''';
  return database.rawQuery(query);
}

/// END INSERTEVENTSFROMAPI

/// BEGIN ADDPROJECT
Future performAddProject(
  Database database, {
  String? name,
  String? objectives,
  String? summary,
  String? startDate,
  String? endDate,
  String? clientName,
  String? budget,
  String? knownIssues,
  String? dependencies,
  String? comments,
  String? statusId,
  String? createdAt,
  String? updatedAt,
  String? publishedAt,
  String? statusName,
}) {
  final query = '''
INSERT INTO projects (
  name,
  objectives,
  summary,
  startDate,
  endDate,
  status,
  clientName,
  budget,
  knownIssues,
  dependencies,
  comments
)
VALUES (
  COALESCE('${name}', ''),
  COALESCE('${objectives}', ''),
  COALESCE('${summary}', ''),
  COALESCE('${startDate}', ''),
  COALESCE('${endDate}', ''),
  json_object(
    'data',
    json_object(
      'id', COALESCE(${statusId}, 0),
      'attributes',
      json_object(
        'createdAt', COALESCE('${createdAt}', ''),
        'updatedAt', COALESCE('${updatedAt}', ''),
        'publishedAt', COALESCE('${publishedAt}', ''),
        'name', COALESCE('${statusName}', '')
      )
    )
  ),
  COALESCE('${clientName}', ''),
  COALESCE(${budget}, 0),
  COALESCE('${knownIssues}', ''),
  COALESCE('${dependencies}', ''),
  COALESCE('${comments}', '')
);
''';
  return database.rawQuery(query);
}

/// END ADDPROJECT
