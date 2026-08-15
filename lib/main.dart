import 'package:flutter/material.dart';
import 'app.dart';
import 'repositories/pou_repository.dart';
import 'database/database.dart';
import 'controllers/pou_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  await database.init();

  final pouRepository = PouRepository(database);

  final pouController = PouController(pouRepository);

  await pouController.loadPou();

  runApp(
    PouApp(
      pouController: pouController,
    ),
  );
}