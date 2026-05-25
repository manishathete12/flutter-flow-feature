import 'package:flutter/foundation.dart';

import '/backend/sqlite/init.dart';
import 'queries/read.dart';
import 'queries/update.dart';

import 'package:sqflite/sqflite.dart';
export 'queries/read.dart';
export 'queries/update.dart';

class SQLiteManager {
  SQLiteManager._();

  static SQLiteManager? _instance;
  static SQLiteManager get instance => _instance ??= SQLiteManager._();

  static late Database _database;
  Database get database => _database;

  static Future initialize() async {
    if (kIsWeb) {
      return;
    }
    _database = await initializeDatabaseFromDbFile(
      'projects',
      '6fz9m_pt.db',
    );
  }

  /// START READ QUERY CALLS

  Future<List<GetEventsDataRow>> getEventsData() => performGetEventsData(
        _database,
      );

  Future<List<ExecuteSQLRow>> executeSQL() => performExecuteSQL(
        _database,
      );

  Future<List<GetProjectsRow>> getProjects() => performGetProjects(
        _database,
      );

  /// END READ QUERY CALLS

  /// START UPDATE QUERY CALLS

  Future insertEventsFromAPI({
    int? id,
    String? title,
    String? date,
    String? time,
    String? location,
    String? category,
    String? banner,
    String? price,
  }) =>
      performInsertEventsFromAPI(
        _database,
        id: id,
        title: title,
        date: date,
        time: time,
        location: location,
        category: category,
        banner: banner,
        price: price,
      );

  Future addProject({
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
  }) =>
      performAddProject(
        _database,
        name: name,
        objectives: objectives,
        summary: summary,
        startDate: startDate,
        endDate: endDate,
        clientName: clientName,
        budget: budget,
        knownIssues: knownIssues,
        dependencies: dependencies,
        comments: comments,
        statusId: statusId,
        createdAt: createdAt,
        updatedAt: updatedAt,
        publishedAt: publishedAt,
        statusName: statusName,
      );

  /// END UPDATE QUERY CALLS
}
