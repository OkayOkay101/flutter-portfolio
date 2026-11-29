import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart' as sqflite;

/// Tests assign an FFI factory here; the app uses the sqflite plugin.
sqflite.DatabaseFactory? appDatabaseFactoryOverride;

sqflite.DatabaseFactory get appDatabaseFactory =>
    appDatabaseFactoryOverride ?? sqflite.databaseFactory;

Future<sqflite.Database> openAppDatabase(
  String fileName, {
  required int version,
  required sqflite.OnDatabaseCreateFn onCreate,
}) async {
  final factory = appDatabaseFactory;
  final directory = await factory.getDatabasesPath();
  return factory.openDatabase(
    p.join(directory, fileName),
    options: sqflite.OpenDatabaseOptions(version: version, onCreate: onCreate),
  );
}
