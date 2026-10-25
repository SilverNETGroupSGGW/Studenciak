import 'package:flutter/material.dart';
import '../controllers/pou_controller.dart';
import '../models/enums/room_type.dart';

class RoomController extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  RoomType get currentRoom => rooms[_currentIndex];

  void _turnOffShowerIfNeeded(PouController pouController) {
    if (pouController.pou?.isTakingShower == true) {
      pouController.switchShowerState(false);
    }
  }

  void next(PouController pouController) {
    _turnOffShowerIfNeeded(pouController);
    _currentIndex = (_currentIndex + 1) % rooms.length;
    notifyListeners();
  }

  void previous(PouController pouController) {
    _turnOffShowerIfNeeded(pouController);
    _currentIndex = (_currentIndex - 1 + rooms.length) % rooms.length;
    notifyListeners();
  }
}
