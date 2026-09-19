import 'package:sqflite/sqflite.dart';
import '../database/database.dart';
import '../models/pou.dart';
import '../config/model_config.dart';

class PouRepository {
  final AppDatabase database;

  PouRepository(this.database);

  Future<Pou?> getPou() async {
    final result = await database.db.query(
      'pou',
      where: 'id = ?',
      whereArgs: [1],
    );

    if (result.isEmpty) {
      return null;
    }

    final data = result.first;

    return Pou(
      id: data['id'] as int,
      name: data['name'] as String,
      money: data['money'] as int,
      energy: data['energy'] as int,
      hp: data['hp'] as int,
      hunger: data['hunger'] as int,
      happiness: data['happiness'] as int,
      weight: data['weight'] as int,
      cleanliness: data['cleanliness'] as int,
      education: data['education'] as int,
      stress: data['stress'] as int,
      caffeine: data['caffeine'] as int,
      beer: data['beer'] as int,
      level: data['level'] as int,
      experience: data['experience'] as int,
      isSleeping: (data['isSleeping'] as int) == 1,
      isTakingShower: (data['isTakingShower'] as int) == 1,
      isLearning: (data['isLearning'] as int) == 1,
      lastUpdated: data['lastUpdated'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['lastUpdated'] as int)
          : DateTime.now(),
    );
  }

  Future<void> savePou(Pou pou) async {
    await database.db.insert('pou', {
      'id': pou.id,
      'name': pou.name,
      'money': pou.money,
      'energy': pou.energy,
      'hp': pou.hp,
      'hunger': pou.hunger,
      'happiness': pou.happiness,
      'weight': pou.weight,
      'cleanliness': pou.cleanliness,
      'education': pou.education,
      'stress': pou.stress,
      'caffeine': pou.caffeine,
      'beer': pou.beer,
      'level': pou.level,
      'experience': pou.experience,
      'isSleeping': pou.isSleeping ? 1 : 0,
      'isTakingShower': pou.isTakingShower ? 1 : 0,
      'isLearning': pou.isLearning ? 1 : 0,
      'lastUpdated': DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Pou> getOrCreatePou() async {
    final existingPou = await getPou();

    if (existingPou != null) {
      return existingPou;
    }

    Pou newPou = Pou(
      id: 1,
      name: 'Student Pou',
      money: DefaultModelConfig.money,
      energy: DefaultModelConfig.energy,
      hp: DefaultModelConfig.hp,
      hunger: DefaultModelConfig.hunger,
      happiness: DefaultModelConfig.happiness,
      weight: DefaultModelConfig.weight,
      cleanliness: DefaultModelConfig.cleanliness,
      education: DefaultModelConfig.education,
      stress: DefaultModelConfig.stress,
      caffeine: DefaultModelConfig.caffeine,
      beer: DefaultModelConfig.beer,
      level: 1,
      experience: 0,
      isSleeping: false,
      isTakingShower: false,
      isLearning: false,
      lastUpdated: DateTime.now(),
    );

    await savePou(newPou);

    return newPou;
  }

  Future<Pou> returnTestPou() async {
    Pou testPou = Pou(
      id: 1,
      name: 'Test Pou',
      money: TestModelConfig.money,
      energy: TestModelConfig.energy,
      hp: TestModelConfig.hp,
      hunger: TestModelConfig.hunger,
      happiness: TestModelConfig.happiness,
      weight: TestModelConfig.weight,
      cleanliness: TestModelConfig.cleanliness,
      education: TestModelConfig.education,
      stress: TestModelConfig.stress,
      caffeine: TestModelConfig.caffeine,
      beer: TestModelConfig.beer,
      level: 1,
      experience: 0,
      isSleeping: false,
      isTakingShower: false,
      isLearning: false,
      lastUpdated: DateTime.now(),
    );

    return testPou;
  }
}
