import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../controllers/pou_controller.dart';

class Learning extends StatefulWidget {
  final PouController pouController;

  const Learning({super.key, required this.pouController});

  @override
  State<Learning> createState() => _LearningState();
}

DateTime? _gameStartTime;

class _LearningState extends State<Learning>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  bool _isPlaying = false;
  bool _isGameOver = false;
  bool _isInitialized = false;

  final double _rockRadius = 60.0;
  final double _playerRadius = 25.0;
  late double _screenHeight;
  late double _screenWidth;

  double _rockX = 0;
  double _rockY = 0;
  double _rockVelocityX = 0;
  double _rockVelocityY = 0;
  double _playerX = 0;
  double _playerY = 0;

  final double _gravity = 0.20;
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_gameLoop);
  }

  void _initGame(BoxConstraints constraints) {
    _screenWidth = constraints.maxWidth;
    _screenHeight = constraints.maxHeight;
    _rockX = _screenWidth / 2;
    _rockY = 100.0;
    _playerX = _screenWidth / 2;
    _playerY = _screenHeight * 0.85;
    _rockVelocityX = 0;
    _rockVelocityY = 0;
    _score = 0;
    _isInitialized = true;
  }

  void _startGame() {
    final random = Random();

    setState(() {
      _gameStartTime = DateTime.now();

      _rockX = _screenWidth / 2;
      _rockY = 100.0;

      double center = _screenWidth / 2;
      double offset = 40.0;
      bool spawnLeft = random.nextBool();

      if (spawnLeft) {
        _playerX =
            _playerRadius +
            random.nextDouble() * ((center - offset) - _playerRadius);
      } else {
        _playerX =
            (center + offset) +
            random.nextDouble() *
                (_screenWidth - _playerRadius - (center + offset));
      }

      double lowerHalf = _screenHeight / 2;
      _playerY =
          lowerHalf +
          random.nextDouble() * (lowerHalf - _playerRadius * 2 - 20);

      _rockVelocityX = 0;
      _rockVelocityY = 0;
      _score = 0;
      _isGameOver = false;
      _isPlaying = true;
    });
    _ticker.start();
  }

  void _gameOver() async {
    _ticker.stop();

    if (_gameStartTime != null) {
      final int secondsSurvived = DateTime.now()
          .difference(_gameStartTime!)
          .inSeconds;
      await widget.pouController.receiveGameRewards(
        0,
        0,
        educationGain: secondsSurvived,
      );
    }

    if (mounted) {
      setState(() {
        _isPlaying = false;
        _isGameOver = true;
      });
    }
  }

  void _gameLoop(Duration elapsed) {
    if (!_isPlaying) return;

    setState(() {
      _rockVelocityY += _gravity;
      _rockY += _rockVelocityY;
      _rockX += _rockVelocityX;

      double dx = _rockX - _playerX;
      double dy = _rockY - _playerY;
      double distance = sqrt(dx * dx + dy * dy);
      double minDist = _rockRadius + _playerRadius;

      if (distance < minDist) {
        double overlap = minDist - distance;
        double nx = dx / distance;
        double ny = dy / distance;

        _rockX += nx * overlap;
        _rockY += ny * overlap;

        _rockVelocityY = 0;
        _rockVelocityX += nx * 0.8;
      }

      if (_rockY > _screenHeight) {
        _gameOver();
      } else if (_rockX - _rockRadius < 0 ||
          _rockX + _rockRadius > _screenWidth) {
        _gameOver();
      } else {
        _score++;
      }
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (!_isInitialized) {
              _initGame(constraints);
            }

            return GestureDetector(
              onPanUpdate: (details) {
                if (_isPlaying) {
                  setState(() {
                    _playerX += details.delta.dx;
                    _playerY += details.delta.dy;
                    _playerX = _playerX.clamp(
                      _playerRadius,
                      _screenWidth - _playerRadius,
                    );
                    _playerY = _playerY.clamp(
                      _screenHeight / 2,
                      _screenHeight - _playerRadius,
                    );
                  });
                }
              },
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/screens/lecture_hall.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    left: _rockX - _rockRadius,
                    top: _rockY - _rockRadius,
                    child: Container(
                      width: _rockRadius * 2,
                      height: _rockRadius * 2,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('assets/icons/rock.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: _playerX - 30,
                    top: _playerY - 30,
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: Image.asset(
                        'assets/images/student/sisyphus.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 20,
                    left: 20,
                    child: Text(
                      'Wynik: $_score',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 32,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),

                  if (!_isPlaying)
                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Builder(
                          builder: (context) {
                            bool noEnergy =
                                (widget.pouController.pou?.energy ?? 0) <= 0;

                            if (noEnergy) {
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Nie samą nauką człowiek żyje, student nie ma siły grać dalej',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Wróć'),
                                  ),
                                ],
                              );
                            }

                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _isGameOver
                                      ? 'Koniec\nWynik: $_score'
                                      : 'Twój głaz spada, Syzyfie',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                  ),
                                ),

                                if (!_isGameOver) ...[
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Przesuń studenta palcem,\naby balansować głazem i nie dać mu spaść albo wypaść poza ekran',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],

                                const SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: _startGame,
                                  child: Text(
                                    _isGameOver ? 'Zacznij od nowa' : 'Start',
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
