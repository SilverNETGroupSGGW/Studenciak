import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:pou_student/config/model_config.dart';
import 'package:pou_student/controllers/achievement_controller.dart';
import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/database/database.dart';
import 'package:pou_student/models/achievement/achievement.dart';
import 'package:pou_student/models/achievement/achievement_statistics.dart';
import 'package:pou_student/models/all_items.dart';
import 'package:pou_student/models/inventory/inventory.dart';
import 'package:pou_student/models/inventory/inventory_item.dart';
import 'package:pou_student/repositories/achievement_repository.dart';
import 'package:pou_student/repositories/item_repository.dart';
import 'package:pou_student/repositories/pou_repository.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'helpers/test_helpers.dart';

void main() {
  late Directory dir;
  late AppDatabase database;

  Future<AppDatabase> openAppDatabase() async {
    final db = AppDatabase();
    await db.init();
    return db;
  }

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  setUp(() async {
    setUpFakeNotifications();
    dir = Directory.systemTemp.createTempSync('pou_db_test');
    await databaseFactory.setDatabasesPath(dir.path);
  });

  tearDown(() async {
    tearDownFakeNotifications();
    await database.db.close();
    dir.deleteSync(recursive: true);
  });

  group('fresh database', () {
    setUp(() async => database = await openAppDatabase());

    test('starts with 3 burgers and 3 apples in the inventory', () async {
      final inventory = await ItemRepository(database).getInventory();

      expect(
        {for (final i in inventory.items) i.item.id: i.quantity},
        {'burger': 3, 'apple': 3},
      );
    });

    test('creates the default student on first start', () async {
      final pou = await PouRepository(database).getOrCreatePou();

      expect(pou.money, DefaultModelConfig.money);
      expect(pou.hunger, DefaultModelConfig.hunger);
      expect(pou.energy, DefaultModelConfig.energy);
      expect(pou.stress, DefaultModelConfig.stress);
      expect(pou.level, 1);
      expect(pou.taskType, -1);
      expect(await database.db.query('pou'), hasLength(1));
    });

    test('achievement statistics default to zero', () async {
      final stats = await AchievementRepository(database).loadStatistics();

      expect(stats.foodEaten, 0);
      expect(stats.level, 1);
    });
  });

  group('save and restore', () {
    setUp(() async => database = await openAppDatabase());

    test(
      'every student field survives closing and reopening the database',
      () async {
        final taskDate = DateTime.fromMillisecondsSinceEpoch(1700000000000);
        final saved = makePou(
          money: 321,
          energy: 11,
          hp: 22,
          hunger: 33,
          happiness: 44,
          weight: 66,
          cleanliness: 77,
          education: 88,
          stress: 99,
          caffeine: 12,
          beer: 13,
          level: 4,
          experience: 600,
          isSleeping: true,
          isTakingShower: true,
          taskDate: taskDate,
          taskType: 0,
          taskTarget1: 60,
          taskTarget2: 2,
          taskProgress: 1,
          taskThresholdReached: true,
          taskFailed: true,
        ).copyWith(equippedHatId: 'clown_hat', equippedShoesId: 'clown_shoes');

        await PouRepository(database).savePou(saved);
        await database.db.close();
        database = await openAppDatabase();
        final r = (await PouRepository(database).getPou())!;

        expect(
          [
            r.money, r.energy, r.hp, r.hunger, r.happiness, r.weight, //
            r.cleanliness, r.education, r.stress, r.caffeine, r.beer,
            r.level, r.experience, r.taskType, r.taskTarget1, r.taskTarget2,
            r.taskProgress,
          ],
          [321, 11, 22, 33, 44, 66, 77, 88, 99, 12, 13, 4, 600, 0, 60, 2, 1],
        );
        expect(r.isSleeping, isTrue);
        expect(r.isTakingShower, isTrue);
        expect(r.taskThresholdReached, isTrue);
        expect(r.taskFailed, isTrue);
        expect(r.taskDate, taskDate);
        expect(r.equippedHatId, 'clown_hat');
        expect(r.equippedShoesId, 'clown_shoes');
        expect(r.equippedTshirtId, isNull);
      },
    );

    test(
      'the stored timestamp is the save time, not the student lastUpdated',
      () async {
        await PouRepository(
          database,
        ).savePou(makePou(lastUpdated: DateTime(2020)));
        final r = (await PouRepository(database).getPou())!;

        expect(DateTime.now().difference(r.lastUpdated).inSeconds, lessThan(5));
      },
    );

    test(
      'loading after time away applies decay and saves the result',
      () async {
        final repo = PouRepository(database);
        await repo.getOrCreatePou();
        await database.db.update('pou', {
          'lastUpdated': minutesAgo(60).millisecondsSinceEpoch,
        });

        final controller = PouController(
          repo,
          AchievementController(repository: AchievementRepository(database)),
        );
        addTearDown(controller.dispose);
        await controller.loadPou();

        expect(controller.pou!.hunger, DefaultModelConfig.hunger - 10);
        expect(controller.pou!.energy, DefaultModelConfig.energy - 10);
        expect((await repo.getPou())!.hunger, DefaultModelConfig.hunger - 10);
      },
    );

    test('inventory is replaced as a whole on save', () async {
      final repo = ItemRepository(database);
      await repo.saveInventory(
        Inventory(
          items: [
            InventoryItem(item: itemCatalog['beer']!, quantity: 2),
            InventoryItem(item: itemCatalog['plain_tshirt']!, quantity: 1),
          ],
        ),
      );

      final restored = await repo.getInventory();
      expect(
        {for (final i in restored.items) i.item.id: i.quantity},
        {'beer': 2, 'plain_tshirt': 1},
      );
    });

    test('an unknown item is skipped on load and kept on save', () async {
      final repo = ItemRepository(database);
      await database.db.insert('inventory', {
        'item_id': 'removed_item',
        'quantity': 1,
      });

      final inventory = await repo.getInventory();
      expect(
        {for (final i in inventory.items) i.item.id: i.quantity},
        {'burger': 3, 'apple': 3},
      );

      await repo.saveInventory(inventory.removeItem('burger'));
      final rows = await database.db.query('inventory');
      expect(
        {for (final row in rows) row['item_id']: row['quantity']},
        {'burger': 2, 'apple': 3, 'removed_item': 1},
      );
    });

    test('achievement statistics and progress round-trip', () async {
      final repo = AchievementRepository(database);
      final completedAt = DateTime.fromMillisecondsSinceEpoch(1700000000000);
      await repo.saveStatistics(
        const AchievementStatistics(foodEaten: 7, moneyEarned: 250, level: 3),
      );
      await repo.saveProgress(
        AchievementProgress(
          achievementId: 'first_shower',
          value: 1,
          completedMilestones: 1,
          completedAt: completedAt,
        ),
      );
      await repo.saveProgress(
        const AchievementProgress(
          achievementId: 'food_eaten',
          value: 7,
          completedMilestones: 1,
        ),
      );

      final stats = await repo.loadStatistics();
      expect([stats.foodEaten, stats.moneyEarned, stats.level], [7, 250, 3]);

      final progress = await repo.loadProgress();
      expect(progress.map((e) => e.achievementId), [
        'first_shower',
        'food_eaten',
      ]);
      expect(progress[0].completedAt, completedAt);
      expect(progress[1].completedAt, isNull);
      expect(progress[1].value, 7);
    });
  });

  group('schema migrations', () {
    Future<void> createOldDatabase(
      int version,
      Future<void> Function(Database db) create,
    ) async {
      final path = p.join(await getDatabasesPath(), 'pou.db');
      final db = await openDatabase(
        path,
        version: version,
        onCreate: (db, _) => create(db),
      );
      await db.close();
    }

    test('a version 1 database upgrades to the current schema', () async {
      await createOldDatabase(1, (db) async {
        await db.execute(
          'CREATE TABLE pou (id INTEGER PRIMARY KEY, name TEXT NOT NULL, '
          'money INTEGER NOT NULL, energy INTEGER NOT NULL, '
          'hp INTEGER NOT NULL, hunger INTEGER NOT NULL, '
          'happiness INTEGER NOT NULL)',
        );
        await db.insert('pou', {
          'id': 1,
          'name': 'Old',
          'money': 42,
          'energy': 70,
          'hp': 90,
          'hunger': 60,
          'happiness': 50,
        });
      });

      database = await openAppDatabase();
      final pou = (await PouRepository(database).getPou())!;

      expect(await database.db.getVersion(), 18);
      expect(pou.money, 42);
      expect(pou.weight, 100);
      expect(pou.cleanliness, 100);
      expect(pou.education, 50);
      expect(pou.stress, 20);
      expect(pou.level, 1);
      expect(pou.taskType, -1);
      expect(pou.equippedHatId, isNull);
      expect(await AchievementRepository(database).loadProgress(), isEmpty);
    });

    test('per-room inventory rows from version 2 are merged per item', () async {
      await createOldDatabase(2, (db) async {
        await db.execute(
          'CREATE TABLE pou (id INTEGER PRIMARY KEY, name TEXT NOT NULL, '
          'money INTEGER NOT NULL, energy INTEGER NOT NULL, '
          'hp INTEGER NOT NULL, hunger INTEGER NOT NULL, '
          'happiness INTEGER NOT NULL)',
        );
        await db.execute(
          'CREATE TABLE inventory (room TEXT NOT NULL, item_id TEXT NOT NULL, '
          'quantity INTEGER NOT NULL, PRIMARY KEY (room, item_id))',
        );
        await db.insert('inventory', {
          'room': 'kitchen',
          'item_id': 'burger',
          'quantity': 2,
        });
        await db.insert('inventory', {
          'room': 'bedroom',
          'item_id': 'burger',
          'quantity': 1,
        });
        await db.insert('inventory', {
          'room': 'kitchen',
          'item_id': 'apple',
          'quantity': 4,
        });
      });

      database = await openAppDatabase();
      final inventory = await ItemRepository(database).getInventory();

      expect(
        {for (final i in inventory.items) i.item.id: i.quantity},
        {'burger': 3, 'apple': 4},
      );
    });
  });
}
