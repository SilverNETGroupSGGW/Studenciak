import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';
import 'package:pou_student/controllers/inventory_controller.dart';

import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/pou.dart';
import 'package:pou_student/models/test_const/test_inventory.dart';
import 'package:pou_student/screens/kitchen_screen.dart';

import 'mocks/pou_repository_mock.dart';
import 'package:pou_student/screens/app_shell.dart';

void main() {
  testWidgets('HomeScreen displays pet stats', (tester) async {
    final repository = MockPetRepository();

    when(() => repository.getOrCreatePou()).thenAnswer(
      (_) async => Pou(
        id: 1,
        name: 'Pou',
        hunger: 80,
        happiness: 90,
        money: 1000,
        energy: 70,
        hp: 100
      ),
    );

    final controller = PouController(repository);
    final inventoryController = InventoryController(testInventory); // Create an instance of InventoryController

    await controller.loadPou();

    await tester.pumpWidget(
      MaterialApp(
        home: AppShell(
          pouController: controller,
          child: KitchenScreen(
            pouController: controller,
            inventoryController: inventoryController, // Pass the inventoryController to KitchenScreen
          ),
        ),
      )
    );    
  });
}
