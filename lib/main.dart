import 'package:flutter/material.dart';
import 'app.dart';
import 'repositiories/pou_repository.dart';
import 'database/database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  await database.init();

  final pouRepository = PouRepository(database);

  runApp(
    PouApp(
      pouRepository: pouRepository,
    ),
  );
}