import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter/material.dart';

import 'package:pou_student/controllers/pou_controller.dart';
import 'package:pou_student/models/pou.dart';
import 'package:pou_student/screens/home_screen.dart';

import 'mocks/pou_repository_mock.dart';

void main() {
  testWidgets('HomeScreen displays pet stats', (tester) async {
    final repository = MockPetRepository();

    when(() => repository.getOrCreatePou()).thenAnswer(
      (_) async => Pou(
        id: 1,
        name: 'Pou',
        hunger: 80,
        happiness: 90,
        money: 100,
        energy: 70,
        hp: 100
      ),
    );

    final controller = PouController(repository);

    await controller.loadPou();

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          pouController: controller,
        ),
      ),
    );

    expect(find.text('HP: 100'), findsOneWidget);
    expect(find.text('Hunger: 80'), findsOneWidget);
    expect(find.text('Money: 100'), findsOneWidget);
  });
}
