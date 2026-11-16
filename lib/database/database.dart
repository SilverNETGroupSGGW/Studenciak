import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  late Database db;

  Future<void> init() async {
    final path = join(await getDatabasesPath(), 'pou.db');

    db = await openDatabase(
      path,
      version: 18,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE pou (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            money INTEGER NOT NULL,
            energy INTEGER NOT NULL,
            hp INTEGER NOT NULL,
            hunger INTEGER NOT NULL,
            happiness INTEGER NOT NULL,
            weight INTEGER NOT NULL,
            cleanliness INTEGER NOT NULL DEFAULT 100,
            education INTEGER NOT NULL DEFAULT 50,
            stress INTEGER NOT NULL DEFAULT 20,
            caffeine INTEGER NOT NULL DEFAULT 0,
            beer INTEGER NOT NULL DEFAULT 0,
            level INTEGER NOT NULL DEFAULT 1,
            experience INTEGER NOT NULL DEFAULT 0,
            isSleeping INTEGER NOT NULL DEFAULT 0,
            isTakingShower INTEGER NOT NULL DEFAULT 0,
            isLearning INTEGER NOT NULL DEFAULT 0,
            lastUpdated INTEGER NOT NULL DEFAULT 0,
            taskDate INTEGER,
            taskType INTEGER,
            taskTarget1 INTEGER,
            taskTarget2 INTEGER,
            taskProgress INTEGER,
            taskThresholdReached INTEGER,
            taskFailed INTEGER,
            taskDescription TEXT,
            equippedHatId TEXT,
            equippedTshirtId TEXT,
            equippedHoodieId TEXT,
            equippedJacketId TEXT,
            equippedPantsId TEXT,
            equippedShoesId TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE inventory (
            item_id TEXT NOT NULL,
            quantity INTEGER NOT NULL,
            PRIMARY KEY (item_id)
          )
        ''');

        await db.insert('inventory', {'item_id': 'burger', 'quantity': 3});
        await db.insert('inventory', {'item_id': 'apple', 'quantity': 3});

        await db.execute('''
          CREATE TABLE achievement_statistics (
            id INTEGER PRIMARY KEY,
            consumedPIWO INTEGER NOT NULL DEFAULT 0,
            showersTaken INTEGER NOT NULL DEFAULT 0,
            foodEaten INTEGER NOT NULL DEFAULT 0,
            moneyEarned INTEGER NOT NULL DEFAULT 0,
            itemsBought INTEGER NOT NULL DEFAULT 0,
            level INTEGER NOT NULL DEFAULT 1,
            tapGamesWon INTEGER NOT NULL DEFAULT 0,
            typingGamesWon INTEGER NOT NULL DEFAULT 0,
            completedTasks INTEGER NOT NULL DEFAULT 0
          )
        ''');

        await db.execute('''
          CREATE TABLE achievement_progress (
            achievementId TEXT PRIMARY KEY,
            value INTEGER NOT NULL DEFAULT 0,
            completedMilestones INTEGER NOT NULL DEFAULT 0,
            completedAt INTEGER
          )''');
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE inventory (
              room TEXT NOT NULL,
              item_id TEXT NOT NULL,
              quantity INTEGER NOT NULL,
              PRIMARY KEY (room, item_id)
            )
          ''');
        }

        if (oldVersion < 3) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN weight INTEGER NOT NULL DEFAULT 100
          ''');
        }

        if (oldVersion < 4) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN lastUpdated INTEGER NOT NULL DEFAULT 0
          ''');

          await db.update('pou', {
            'lastUpdated': DateTime.now().millisecondsSinceEpoch,
          });
        }

        if (oldVersion < 5) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN isSleeping INTEGER NOT NULL DEFAULT 0
          ''');
        }

        if (oldVersion < 6) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN cleanliness INTEGER NOT NULL DEFAULT 100
          ''');
        }

        if (oldVersion < 7) {
          await db.execute('''
              ALTER TABLE pou ADD COLUMN isTakingShower INTEGER NOT NULL DEFAULT 0
            ''');

          await db.execute('''
              ALTER TABLE pou ADD COLUMN isLearning INTEGER NOT NULL DEFAULT 0
            ''');
        }

        if (oldVersion < 8) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN education INTEGER NOT NULL DEFAULT 50
          ''');
        }

        if (oldVersion < 9) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN level INTEGER NOT NULL DEFAULT 1
          ''');
          await db.execute('''
            ALTER TABLE pou ADD COLUMN experience INTEGER NOT NULL DEFAULT 0
          ''');
        }

        if (oldVersion < 10) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN stress INTEGER NOT NULL DEFAULT 20
          ''');
        }

        if (oldVersion < 11) {
          await db.execute('''
            ALTER TABLE pou ADD COLUMN caffeine INTEGER NOT NULL DEFAULT 0
          ''');
          await db.execute('''
            ALTER TABLE pou ADD COLUMN beer INTEGER NOT NULL DEFAULT 0
          ''');
        }

        if (oldVersion < 12) {
          await db.execute('ALTER TABLE pou ADD COLUMN taskDate INTEGER');
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskType INTEGER DEFAULT -1',
          );
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskTarget1 INTEGER DEFAULT 0',
          );
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskTarget2 INTEGER DEFAULT 0',
          );
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskProgress INTEGER DEFAULT 0',
          );
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskThresholdReached INTEGER DEFAULT 0',
          );
          await db.execute(
            'ALTER TABLE pou ADD COLUMN taskFailed INTEGER DEFAULT 0',
          );
          await db.execute('ALTER TABLE pou ADD COLUMN taskDescription TEXT');
        }

        if (oldVersion < 13) {
          await db.execute('''
            CREATE TABLE achievement_statistics (
              id INTEGER PRIMARY KEY,
              consumedPIWO INTEGER NOT NULL DEFAULT 0,
              showersTaken INTEGER NOT NULL DEFAULT 0,
              foodEaten INTEGER NOT NULL DEFAULT 0,
              moneyEarned INTEGER NOT NULL DEFAULT 0,
              itemsBought INTEGER NOT NULL DEFAULT 0,
              level INTEGER NOT NULL DEFAULT 1,
              tapGamesWon INTEGER NOT NULL DEFAULT 0,
              typingGamesWon INTEGER NOT NULL DEFAULT 0,
              completedTasks INTEGER NOT NULL DEFAULT 0
            )
          ''');

          await db.execute('''
            CREATE TABLE achievement_progress (
              achievementId TEXT PRIMARY KEY,
              value INTEGER NOT NULL DEFAULT 0,
              completedMilestones INTEGER NOT NULL DEFAULT 0,
              completedAt INTEGER
            )''');
        }

        if (oldVersion < 16) {
          await db.execute('''
            CREATE TABLE inventory_new (
              item_id TEXT NOT NULL,
              quantity INTEGER NOT NULL,
              PRIMARY KEY (item_id)
            )
          ''');

          await db.execute('''
            INSERT INTO inventory_new (item_id, quantity)
            SELECT item_id, SUM(quantity)
            FROM inventory
            GROUP BY item_id
          ''');

          await db.execute('DROP TABLE inventory');
          await db.execute('ALTER TABLE inventory_new RENAME TO inventory');
        }

        if (oldVersion < 17) {
          final inventoryColumns = await db.rawQuery(
            'PRAGMA table_info(inventory)',
          );
          final hasRoomColumn = inventoryColumns.any(
                (column) => column['name'] == 'room',
          );

          if (hasRoomColumn) {
            await db.execute('''
              CREATE TABLE inventory_new (
                item_id TEXT NOT NULL,
                quantity INTEGER NOT NULL,
                PRIMARY KEY (item_id)
              )
            ''');

            await db.execute('''
              INSERT INTO inventory_new (item_id, quantity)
              SELECT item_id, SUM(quantity)
              FROM inventory
              GROUP BY item_id
            ''');

            await db.execute('DROP TABLE inventory');
            await db.execute('ALTER TABLE inventory_new RENAME TO inventory');
          }
        }

        if (oldVersion < 18) {
          await db.execute('ALTER TABLE pou ADD COLUMN equippedHatId TEXT');
          await db.execute('ALTER TABLE pou ADD COLUMN equippedTshirtId TEXT');
          await db.execute('ALTER TABLE pou ADD COLUMN equippedHoodieId TEXT');
          await db.execute('ALTER TABLE pou ADD COLUMN equippedJacketId TEXT');
          await db.execute('ALTER TABLE pou ADD COLUMN equippedPantsId TEXT');
          await db.execute('ALTER TABLE pou ADD COLUMN equippedShoesId TEXT');
        }
      },
    );
  }
}