import 'package:sqflite/sqflite.dart';

import '../../app/db.dart';

/// Opens a version 1 database on first use. Only a successful open is kept, so
/// the call after a failed one tries again.
class LazyDatabase {
  LazyDatabase(this.fileName, this.onCreate);

  final String fileName;
  final OnDatabaseCreateFn onCreate;

  Future<Database>? _opening;

  Future<Database> get() async {
    final opening = _opening ??= openAppDatabase(
      fileName,
      version: 1,
      onCreate: onCreate,
    );
    try {
      return await opening;
    } catch (_) {
      if (identical(_opening, opening)) _opening = null;
      rethrow;
    }
  }

  /// Closes the database if it is open. [get] opens it again.
  Future<void> close() async {
    final opening = _opening;
    if (opening == null) return;
    _opening = null;
    final Database database;
    try {
      database = await opening;
    } catch (_) {
      return; // It never opened, and [get] already reported why.
    }
    await database.close();
  }
}
