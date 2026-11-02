import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';
import 'package:pou_student/controllers/inventory_controller.dart';
import 'package:pou_student/controllers/sound_controller.dart';

import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/pou.dart';

import 'mocks/pou_repository_mock.dart';
import 'package:pou_student/screens/app_shell.dart';
import 'mocks/item_repository_mock.dart';
import 'mocks/achievement_repository_mock.dart';
import 'package:pou_student/controllers/shop_controller.dart';
import 'package:pou_student/widgets/room/upper_bar.dart';
import 'package:pou_student/widgets/status/feature_bar.dart';

import 'package:pou_student/controllers/room_controller.dart';
import 'package:pou_student/screens/bathroom_screen.dart';
import 'package:pou_student/controllers/achievement_controller.dart';
import 'package:pou_student/models/inventory/inventory.dart';
import 'package:pou_student/controllers/game_actions.dart';

void main() {
  testWidgets('App is initalized successfully', (tester) async {
    final pouRepository = MockPouRepository();
    final itemRepository = MockItemRepository();
    final achievementRepository = MockAchievementRepository();

    when(() => pouRepository.getOrCreatePou()).thenAnswer(
      (_) async => Pou(
        id: 1,
        name: 'Pou',
        hunger: 80,
        happiness: 90,
        money: 1000,
        energy: 70,
        hp: 100,
        weight: 100,
        cleanliness: 80,
        education: 50,
        stress: 20,
        caffeine: 0,
        beer: 0,
        level: 1,
        experience: 0,
        isSleeping: false,
        lastUpdated: DateTime.now(),
      ),
    );

    when(
      () => itemRepository.getInventory(),
    ).thenAnswer((_) async => Inventory(items: []));

    final achievementController = AchievementController(repository: achievementRepository);
    final pouController = PouController(pouRepository, achievementController);
    final inventoryController = InventoryController(itemRepository);
    final shopController = ShopController(
      pouController: pouController,
      inventoryController: inventoryController,
      achievementController: AchievementController(repository: achievementRepository),
    );
    final roomController = RoomController();
    final soundController = SoundController();

    await pouController.loadPou();
    await inventoryController.loadInventory();
    await soundController.initialize();

    final gameActions = GameActions(
      pouController: pouController,
      inventoryController: inventoryController,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: AppShell(
          pouController: pouController,
          inventoryController: inventoryController,
          shopController: shopController,
          roomController: roomController,
          achievementController: achievementController,
          soundController: soundController,
          gameActions: gameActions,
        ),
      ),
    );

    pouController.dispose();
  });

  testWidgets('Tapping UpperBar opens StatusScreen dialog', (tester) async {
    final pouRepository = MockPouRepository();
    final achievement = MockAchievementRepository();

    when(() => pouRepository.getOrCreatePou()).thenAnswer(
      (_) async => Pou(
        id: 1,
        name: 'Pou',
        hunger: 80,
        happiness: 90,
        money: 1000,
        energy: 70,
        hp: 100,
        weight: 100,
        cleanliness: 80,
        education: 50,
        stress: 20,
        caffeine: 0,
        beer: 0,
        level: 1,
        experience: 0,
        isSleeping: false,
        lastUpdated: DateTime.now(),
      ),
    );

    final achievementController = AchievementController(repository: achievement);
    final pouController = PouController(pouRepository, achievementController);
    await pouController.loadPou();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: UpperBar(pouController: pouController)),
      ),
    );

    final statusTapTarget = find.descendant(
      of: find.byType(UpperBar),
      matching: find.byWidgetPredicate(
        (widget) =>
            widget is GestureDetector &&
            widget.onTap != null &&
            widget.child is FeatureBar,
      ),
    );

    expect(statusTapTarget, findsOneWidget);

    final gesture = tester.widget<GestureDetector>(statusTapTarget);
    gesture.onTap?.call();
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.text('Status studenta'),
      ),
      findsOneWidget,
    );

    pouController.dispose();
  });

  testWidgets('Bathroom soap is draggable', (tester) async {
    final pouRepository = MockPouRepository();
    final itemRepository = MockItemRepository();
    final achievementRepository = MockAchievementRepository();

    when(() => pouRepository.getOrCreatePou()).thenAnswer(
      (_) async => Pou(
        id: 1,
        name: 'Pou',
        hunger: 80,
        happiness: 90,
        money: 1000,
        energy: 70,
        hp: 100,
        weight: 100,
        cleanliness: 80,
        education: 50,
        stress: 20,
        caffeine: 0,
        beer: 0,
        level: 1,
        experience: 0,
        isSleeping: false,
        lastUpdated: DateTime.now(),
      ),
    );

    when(
      () => itemRepository.getInventory(),
    ).thenAnswer((_) async =>  Inventory(items: []));

    final achievementController = AchievementController(repository: achievementRepository);
    final pouController = PouController(pouRepository, achievementController);
    final inventoryController = InventoryController(itemRepository);
    final soundController = SoundController();

    await pouController.loadPou();
    await inventoryController.loadInventory();
    await soundController.initialize();

    await tester.pumpWidget(
      MaterialApp(
        home: BathroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
          soundController: soundController,
        ),
      ),
    );

    expect(
      find.byWidgetPredicate((widget) => widget is Draggable<String>),
      findsOneWidget,
    );

    pouController.dispose();
  });
}
