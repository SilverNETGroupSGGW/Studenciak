import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

class TypingGameController extends ChangeNotifier {
  static const int _maxTime = 15;
  static const int _maxErrors = 5;
  static const int _baseCoins = 5;
  static const int _baseExperience = 5;

  static const List<String> _phrases = [
    'Hello world',
    'Flutter is awesome',
    'I love programming',
    'Time to write some code',
    'Practice makes perfect',
    'Welcome to the typing game',
  ];

  final Random _random = Random();

  Timer? _timer;

  late String phrase;

  String typedText = '';

  int timeLeft = _maxTime;
  int errors = 0;

  bool isRunning = false;
  bool isFinished = false;

  int moneyReward = 0;
  int experienceReward = 0;

  void startGame() {
    _cancelTimer();

    phrase = _phrases[_random.nextInt(_phrases.length)];

    typedText = '';
    timeLeft = _maxTime;
    errors = 0;

    isRunning = true;
    isFinished = false;

    moneyReward = 0;
    experienceReward = 0;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());

    notifyListeners();
  }

  void updateText(String text) {
    if (!isRunning) return;

    typedText = text;

    _calculateErrors();

    if (typedText.length >= phrase.length) {
      _finishGame();
      return;
    }

    notifyListeners();
  }

  void _tick() {
    timeLeft--;

    if (timeLeft <= 0) {
      //timeLeft = 0;
      _finishGame();
      return;
    }

    notifyListeners();
  }

  void _calculateErrors() {
    errors = 0;

    final length = min(
      typedText.length,
      phrase.length,
    );

    for (int i = 0; i < length; i++) {
      if (typedText[i] != phrase[i]) {
        errors++;
      }
    }
  }

  void _calculateRewards() {
    moneyReward = 0;
    experienceReward = 0;

    if (success) {
      final timeFactor = max(0, (_maxTime - timeLeft) / _maxTime);
      final errorFactor = max(0, (_maxErrors - errors) / _maxErrors);

      moneyReward = (_baseCoins * timeFactor * errorFactor).round();
      experienceReward =
          (_baseExperience * timeFactor * errorFactor).round();
    }
  }

  bool get success {
    return isFinished &&
        typedText.length >= phrase.length &&
        timeLeft >= 0 &&
        errors <= _maxErrors;
  }

  void _finishGame() {
    _cancelTimer();

    isRunning = false;
    isFinished = true;
    _calculateRewards();

    notifyListeners();
  }

  void stopGame() {
    _cancelTimer();

    isRunning = false;
    notifyListeners();
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }
}