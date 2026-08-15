import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  late Database db;

  Future<void> init() async {
    final path = join(
      await getDatabasesPath(),
      'pou.db',
    );

    db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE pou (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            money INTEGER NOT NULL,
            energy INTEGER NOT NULL,
            hp INTEGER NOT NULL,
            hunger INTEGER NOT NULL,
            happiness INTEGER NOT NULL
          )
        ''');
      },
    );
  }
}