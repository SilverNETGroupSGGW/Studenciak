import 'package:sqflite/sqflite.dart';
import '../database/database.dart';
import '../models/pou.dart';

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
      money: 0,
      energy: 100,
      hp: 100,
      hunger: 100,
      happiness: 100,
      weight:
          100, // 100 meanig default,  >150 means overweight, < 50 means underweight
      cleanliness: 70,
      education: 50,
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
      money: 1000,
      energy: 80,
      hp: 90,
      hunger: 70,
      happiness: 85,
      weight: 100,
      cleanliness: 60,
      education: 50,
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
