import 'dart:io';

import 'package:flutter_portfolio/app/db.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// Gives every test real SQLite files in its own empty temporary directory.
/// Returns a getter for that directory.
Directory Function() useTempDatabases() {
  late Directory directory;
  setUpAll(sqfliteFfiInit);
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('portfolio_db_test');
    await databaseFactoryFfi.setDatabasesPath(directory.path);
    appDatabaseFactoryOverride = databaseFactoryFfi;
  });
  // Stores are closed with addTearDown, which runs before this.
  tearDown(() async {
    appDatabaseFactoryOverride = null;
    await directory.delete(recursive: true);
  });
  return () => directory;
}
