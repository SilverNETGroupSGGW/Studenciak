import 'package:flutter/material.dart';

import '../models/enums/room_type.dart';

class RoomController extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  RoomType get currentRoom => rooms[_currentIndex];

  void next() {
    _currentIndex = (_currentIndex + 1) % rooms.length;
    notifyListeners();
  }

  void previous() {
    _currentIndex = (_currentIndex - 1 + rooms.length) % rooms.length;
    notifyListeners();
  }
}
