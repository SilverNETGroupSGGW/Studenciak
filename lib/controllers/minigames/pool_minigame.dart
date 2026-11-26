import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../controllers/pou_controller.dart';
import '../../config/model_config.dart';

class PoolMinigame extends StatefulWidget {
  final PouController pouController;

  const PoolMinigame({super.key, required this.pouController});

  @override
  State<PoolMinigame> createState() => _PoolMinigameState();
}

class _PoolMinigameState extends State<PoolMinigame>
    with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  bool _isPlaying = false;
  bool _isGameOver = false;
  bool _isInitialized = false;

  late double _screenHeight;
  late double _screenWidth;

  final double _playerSize = 100.0;
  final double _hitboxRadius = 30.0;

  double _playerX = 0;
  double _playerY = 0;
  double _velocityY = 0;
  double _velocityX = 0;

  final double _gravity = 0.125;
  final double _jumpForce = 4.5;
  final double _horizontalForceMultiplier = 0.1;

  bool _areArmsForward = true;

  DateTime? _gameStartTime;
  int _secondsSurvived = 0;
  int _weightLost = 0;
  int _initialEnergy = 0;
  String _gameOverReason = 'Utonąłeś';

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_gameLoop);
  }

  void _initGame(BoxConstraints constraints) {
    _screenWidth = constraints.maxWidth;
    _screenHeight = constraints.maxHeight;
    _playerX = (_screenWidth - _playerSize) / 2;
    _playerY = _screenHeight * 0.2;
    _isInitialized = true;
  }

  void _startGame() {
    setState(() {
      _initialEnergy = widget.pouController.pou?.energy ?? 0;
      _gameStartTime = DateTime.now();
      _playerX = (_screenWidth - _playerSize) / 2;
      _playerY = _screenHeight * 0.2;
      _velocityY = 0;
      _velocityX = 0;
      _secondsSurvived = 0;
      _weightLost = 0;
      _areArmsForward = true;
      _isPlaying = true;
      _isGameOver = false;
      _gameOverReason = 'Utonąłeś';
    });
    _ticker.start();
  }

  Future<void> _gameOver({String reason = 'Utonąłeś'}) async {
    _ticker.stop();

    _weightLost = _secondsSurvived ~/ 15;

    //<20kg
    if (_weightLost > 20) _weightLost = 20;

    int energyConsumed = _weightLost * 5;
    int happinessGained = _secondsSurvived ~/ 10;

    if (widget.pouController.pou != null) {
      final pou = widget.pouController.pou!;
      final updatedPou = pou.copyWith(
        weight: (pou.weight - _weightLost).clamp(30, ModelConfig.maxWeight),
        energy: (pou.energy - energyConsumed).clamp(0, ModelConfig.maxEnergy),
        happiness: (pou.happiness + happinessGained).clamp(
          0,
          ModelConfig.maxHappiness,
        ),
      );
      await widget.pouController.savePou(updatedPou);
    }

    if (mounted) {
      setState(() {
        _gameOverReason = reason;
        _isPlaying = false;
        _isGameOver = true;
      });
    }
  }

  void _gameLoop(Duration elapsed) {
    if (!_isPlaying) return;

    setState(() {
      _velocityY += _gravity;
      _playerY += _velocityY;

      _playerX += _velocityX;
      _velocityX *= 0.98;

      if (_playerX < 0) {
        _playerX = 0;
        _velocityX = -_velocityX * 0.5;
      } else if (_playerX > _screenWidth - _playerSize) {
        _playerX = _screenWidth - _playerSize;
        _velocityX = -_velocityX * 0.5;
      }

      if (_gameStartTime != null) {
        _secondsSurvived = DateTime.now().difference(_gameStartTime!).inSeconds;
      }

      int currentWeightLost = _secondsSurvived ~/ 15;
      int energyConsumed = currentWeightLost * 5;

      if (currentWeightLost >= 20) {
        _gameOver(reason: 'Trening zakończony, wystarczająco się namachałeś');
        return;
      } else if (_initialEnergy - energyConsumed <= 0) {
        _gameOver(reason: 'Brak sił');
        return;
      }

      double studentCenterY = _playerY + (_playerSize / 2);

      if (studentCenterY - _hitboxRadius < 0) {
        _playerY = _hitboxRadius - (_playerSize / 2);
        _velocityY = 0;
      }

      if (studentCenterY + _hitboxRadius >= _screenHeight) {
        _playerY = _screenHeight - _hitboxRadius - (_playerSize / 2);
        _gameOver(reason: 'Utonąłeś');
      }
    });
  }

  void _handleTap(TapUpDetails details) {
    if (!_isPlaying) return;

    final tapX = details.localPosition.dx;
    final tapY = details.localPosition.dy;

    final studentCenterX = _playerX + _playerSize / 2;
    final studentCenterY = _playerY + _playerSize / 2;

    bool isUnderneathHorizontally =
        (tapX > studentCenterX - 100) && (tapX < studentCenterX + 100);
    bool isBelow = tapY > studentCenterY;

    if (isBelow && isUnderneathHorizontally) {
      setState(() {
        _velocityY = -_jumpForce;

        double distanceX = studentCenterX - tapX;
        _velocityX = distanceX * _horizontalForceMultiplier;

        _areArmsForward = !_areArmsForward;
      });
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (!_isInitialized) {
              _initGame(constraints);
            }

            return GestureDetector(
              onTapUp: _handleTap,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/screens/swimming_pool.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    left: _playerX,
                    top: _playerY,
                    child: SizedBox(
                      width: _playerSize,
                      height: _playerSize,
                      child: Image.asset(
                        _areArmsForward
                            ? 'assets/images/student/swim1.png'
                            : 'assets/images/student/swim2.png',
                        fit: BoxFit.contain,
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

                  if (_isPlaying)
                    Positioned(
                      top: 20,
                      left: 20,
                      child: Text(
                        'Czas: ${_secondsSurvived}s\nSpalasz: ${_secondsSurvived ~/ 15}kg',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                        ),
                      ),
                    ),

                  if (!_isPlaying)
                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(16),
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
                                    'Student nie ma siły pływać. Musi odpocząć',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 22,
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
                                      ? _gameOverReason
                                      : 'Trening na basenie',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                if (!_isGameOver)
                                  const Text(
                                    'Zasady:\nKlikaj bezpośrednio pod studentem, aby odbijać go do góry. Nie pozwól mu utonąć',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),

                                if (_isGameOver)
                                  Text(
                                    'Twój czas: $_secondsSurvived sekund\nSpalono: $_weightLost kg',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.yellow,
                                      fontSize: 20,
                                      height: 1.5,
                                    ),
                                  ),

                                const SizedBox(height: 24),
                                ElevatedButton(
                                  onPressed: _startGame,
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 12,
                                    ),
                                  ),
                                  child: Text(
                                    _isGameOver ? 'Zagraj ponownie' : 'Start',
                                    style: const TextStyle(fontSize: 18),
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
