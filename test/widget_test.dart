import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';
import 'package:pou_student/controllers/inventory_controller.dart';

import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/pou.dart';

import 'mocks/pou_repository_mock.dart';
import 'package:pou_student/screens/app_shell.dart';
import 'mocks/item_repository_mock.dart';
import 'package:pou_student/controllers/shop_controller.dart';

import 'package:pou_student/models/initial/initial_inventory.dart';
import 'package:pou_student/controllers/room_controller.dart';
import 'package:pou_student/screens/bathroom_screen.dart';

void main() {
  testWidgets('App is initalized successfully', (tester) async {
    final pouRepository = MockPouRepository();
    final itemRepository = MockItemRepository();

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
        isClean: true,
        isSleeping: false,
        lastUpdated: DateTime.now()
      ),
    );

    when(() => itemRepository.getInventory()).thenAnswer(
      (_) async => initialInventory
    );

    final pouController = PouController(pouRepository);
    final inventoryController = InventoryController(itemRepository);
    final shopController = ShopController(
      pouController: pouController,
      inventoryController: inventoryController,
    );
    final roomController = RoomController();

    await pouController.loadPou();
    await inventoryController.loadInventory(); 

    await tester.pumpWidget(
      MaterialApp(
        home: AppShell(
          pouController: pouController,
          inventoryController: inventoryController,
          shopController: shopController,
          roomController: roomController,
        ),
      )
    );    
  });

  testWidgets('Bathroom soap is draggable', (tester) async {
    final pouRepository = MockPouRepository();
    final itemRepository = MockItemRepository();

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
        isClean: true,
        isSleeping: false,
        lastUpdated: DateTime.now(),
      ),
    );

    when(() => itemRepository.getInventory()).thenAnswer(
      (_) async => initialInventory,
    );

    final pouController = PouController(pouRepository);
    final inventoryController = InventoryController(itemRepository);

    await pouController.loadPou();
    await inventoryController.loadInventory();

    await tester.pumpWidget(
      MaterialApp(
        home: BathroomScreen(
          pouController: pouController,
          inventoryController: inventoryController,
        ),
      ),
    );

    expect(
      find.byWidgetPredicate(
        (widget) => widget is Draggable<String>,
      ),
      findsOneWidget,
    );
  });
}
