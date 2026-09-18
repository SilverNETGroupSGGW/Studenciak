import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

enum TileColor { first, second }

class TapGameController extends ChangeNotifier {
  final Random _random = Random();

  Timer? _timer;

  int timeLeft = 30;
  bool isRunning = false;

  List<List<TileColor>> grid = [];

  int rows = 0;
  int columns = 0;

  int moneyReward = 0;
  int experienceReward = 0;
  int successfulRounds = 0;

  void startGame() {
    _timer?.cancel();

    timeLeft = 30;
    isRunning = true;
    moneyReward = 0;
    experienceReward = 0;
    successfulRounds = 0;

    _generateGrid();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());

    notifyListeners();
  }

  void _tick() {
    if (timeLeft <= 1) {
      timeLeft = 0;
      isRunning = false;
      _timer?.cancel();
      notifyListeners();
      return;
    }

    timeLeft--;
    notifyListeners();
  }

  void _generateGrid() {
    rows = _random.nextInt(4) + 2; // 2–6
    columns = _random.nextInt(4) + 2; // 2–6

    grid = List.generate(
      rows,
      (_) => List.generate(
        columns,
        (_) => _random.nextBool() ? TileColor.first : TileColor.second,
      ),
    );

    if (_isCompleted()) {
      grid[0][0] = _otherColor(grid[0][0]);
    }
  }

  void tapTile(int row, int column) {
    if (!isRunning) return;

    grid[row][column] = _otherColor(grid[row][column]);

    if (_isCompleted()) {
      _handleSuccess();
    }

    notifyListeners();
  }

  TileColor _otherColor(TileColor color) {
    return color == TileColor.first ? TileColor.second : TileColor.first;
  }

  bool _isCompleted() {
    final firstColor = grid[0][0];

    for (final row in grid) {
      for (final tile in row) {
        if (tile != firstColor) {
          return false;
        }
      }
    }

    return true;
  }

  void _handleSuccess() {
    timeLeft += _random.nextInt(3) + 1; 
    moneyReward += _random.nextInt(5) + 1; 
    experienceReward += _random.nextInt(5) + 1;
    successfulRounds++;

    _generateGrid();
  }

  void stopGame() {
    _timer?.cancel();
    _timer = null;
    isRunning = false;

    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
