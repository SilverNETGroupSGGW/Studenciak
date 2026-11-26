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
      lastUpdated: data['lastUpdated'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['lastUpdated'] as int)
          : DateTime.now(),

      taskDate: data['taskDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(data['taskDate'] as int)
          : null,
      taskType: data['taskType'] as int? ?? -1,
      taskTarget1: data['taskTarget1'] as int? ?? 0,
      taskTarget2: data['taskTarget2'] as int? ?? 0,
      taskProgress: data['taskProgress'] as int? ?? 0,
      taskThresholdReached: (data['taskThresholdReached'] as int? ?? 0) == 1,
      taskFailed: (data['taskFailed'] as int? ?? 0) == 1,
      taskDescription:
          data['taskDescription'] as String? ??
          "Kliknij w kalendarz, aby wylosować zadanie na dziś.",

      equippedHatId: data['equippedHatId'] as String?,
      equippedTshirtId: data['equippedTshirtId'] as String?,
      equippedHoodieId: data['equippedHoodieId'] as String?,
      equippedJacketId: data['equippedJacketId'] as String?,
      equippedPantsId: data['equippedPantsId'] as String?,
      equippedShoesId: data['equippedShoesId'] as String?,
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
      'lastUpdated': DateTime.now().millisecondsSinceEpoch,

      'taskDate': pou.taskDate?.millisecondsSinceEpoch,
      'taskType': pou.taskType,
      'taskTarget1': pou.taskTarget1,
      'taskTarget2': pou.taskTarget2,
      'taskProgress': pou.taskProgress,
      'taskThresholdReached': pou.taskThresholdReached ? 1 : 0,
      'taskFailed': pou.taskFailed ? 1 : 0,
      'taskDescription': pou.taskDescription,

      'equippedHatId': pou.equippedHatId,
      'equippedTshirtId': pou.equippedTshirtId,
      'equippedHoodieId': pou.equippedHoodieId,
      'equippedJacketId': pou.equippedJacketId,
      'equippedPantsId': pou.equippedPantsId,
      'equippedShoesId': pou.equippedShoesId,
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
      lastUpdated: DateTime.now(),

      taskDate: null,
      taskType: -1,
      taskTarget1: 0,
      taskTarget2: 0,
      taskProgress: 0,
      taskThresholdReached: false,
      taskFailed: false,
      taskDescription: "Kliknij w kalendarz, aby wylosować zadanie na dziś.",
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
      lastUpdated: DateTime.now(),

      taskDate: null,
      taskType: -1,
      taskTarget1: 0,
      taskTarget2: 0,
      taskProgress: 0,
      taskThresholdReached: false,
      taskFailed: false,
      taskDescription: "Kliknij w kalendarz, aby wylosować zadanie na dziś.",
    );

    return testPou;
  }
}
