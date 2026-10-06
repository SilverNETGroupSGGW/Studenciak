import 'package:flutter/cupertino.dart';
import 'package:pou_student/models/item/consumable_item.dart';
import 'dart:math';
import 'dart:async';

import '../models/pou.dart';
import '../repositories/pou_repository.dart';
import 'package:pou_student/widgets/hunger_animation.dart';
import 'package:pou_student/widgets/student/shake_widget.dart';
import '../config/model_config.dart';
import 'package:pou_student/helpers/daily_task_generator.dart';
import 'package:pou_student/helpers/notification_service.dart';
import 'achievement_controller.dart';

class PouController extends ChangeNotifier {
  final PouRepository repository;
  final AchievementController? achievementController;

  Pou? _pou;

  Pou? get pou => _pou;

  bool hasBubbles = false;
  Timer? _gameTickTimer;

  PouController(this.repository, this.achievementController);

  void setBubblesState(bool state) {
    if (hasBubbles != state) {
      hasBubbles = state;
      notifyListeners();
    }
  }

  Future<void> loadPou() async {
    _pou = await repository.getOrCreatePou();

    await applyTimeDecay();
    _gameTickTimer?.cancel();

    _gameTickTimer = Timer.periodic(const Duration(seconds: 30), (timer) async {
      if (_pou != null) {
        await applyTimeDecay();
      }
    });

    notifyListeners();
  }

  Future<void> savePou(Pou pou) async {
    final previousPou = _pou;
    _pou = pou;
    await repository.savePou(pou);

    if (previousPou != null) {
      if (pou.level != previousPou.level) {
        await achievementController?.syncLevel(pou.level);
      }

      final moneyEarned = pou.money - previousPou.money;
      if (moneyEarned > 0) {
        await achievementController?.updateStatistics(
          moneyEarnedIncrement: moneyEarned,
        );
      }
    }

    await NotificationService.cancelEnergyNotification();
    await NotificationService.cancelHungerNotification();
    await NotificationService.cancelHappinessNotification();

    if (!_pou!.isSleeping) {
      await NotificationService.scheduleEnergyNotification(_pou!.energy);
      await NotificationService.scheduleHungerNotification(_pou!.hunger);
      await NotificationService.scheduleHappinessNotification(_pou!.happiness);
    }

    notifyListeners();
  }

  Future<void> loadTestPou() async {
    _pou = await repository.returnTestPou();
    notifyListeners();
  }

  List<Widget> getStudentLayers() {
    if (pou == null) return [];

    final layers = <Widget>[
      Image.asset(
        'lib/assets/images/student/student_lump.png',
        fit: BoxFit.contain,
      ),
    ];

    if (_pou!.hp < ModelConfig.layerHpThreshold) {
      layers.add(Image.asset('lib/assets/images/student/student_sick.png'));
    }

    if (_pou!.hunger < ModelConfig.layerHungerThreshold) {
      layers.add(const HungerAnimation());
    }

    if (_pou!.energy < ModelConfig.layerEnergyThreshold) {
      layers.add(Image.asset('lib/assets/images/student/student_tired.png'));
    }

    if (_pou!.cleanliness < ModelConfig.layerCleanlinessThreshold) {
      layers.add(Image.asset('lib/assets/images/student/student_dirty.png'));
    }

    if (_pou!.happiness < ModelConfig.layerHappinessThreshold) {
      layers.add(Image.asset('lib/assets/images/student/student_sad.png'));
    }

    if (_pou!.caffeine > ModelConfig.stressHighCaffeineThreshold) {
      // TODO: Dodać grafikę nakofeinowanego studenta
      layers.add(
        Image.asset('lib/assets/images/student/student_caffeinated.png'),
      );
    }

    if (_pou!.beer > ModelConfig.layerBeerDrunkThreshold) {
      // TODO: Dodać grafikę pijanego studenta
      layers.add(Image.asset('lib/assets/images/student/student_drunk.png'));
    }

    if (_pou!.beer < ModelConfig.stressLowBeerThreshold) {
      // TODO: Dodać grafikę za mało pijanego studenta
      layers.add(Image.asset('lib/assets/images/student/student_sober.png'));
    }

    final bool isHighlyStressed =
        _pou!.stress > ModelConfig.layerStressThreshold;

    return [
      ShakeWidget(
        isShaking: isHighlyStressed,
        child: Stack(alignment: Alignment.center, children: layers),
      ),
    ];
  }

  (int, int) handleExperienceGain(int experience) {
    if (_pou == null) return (0, 0);

    int currentLevel = _pou!.level;
    int finalExperience = _pou!.experience + experience;

    while (finalExperience >= experienceForLevel(currentLevel)) {
      currentLevel++;
    }

    return (finalExperience, currentLevel);
  }

  Future<void> consumeItem(ConsumableItem item) async {
    if (_pou == null) return;

    await applyTimeDecay();

    final effect = item.effect;
    final (finalExperience, currentLevel) = handleExperienceGain(
      effect.experience,
    );

    int newTaskProgress = _pou!.taskProgress;
    bool newTaskFailed = _pou!.taskFailed;

    if (_pou!.taskType == 0 && effect.beer > 0) {
      newTaskProgress += 1;
      if (newTaskProgress > _pou!.taskTarget2) newTaskFailed = true;
    }

    final updatedPou = _pou!.copyWith(
      hp: (_pou!.hp + effect.hp).clamp(0, ModelConfig.maxHp),
      hunger: (_pou!.hunger + effect.hunger).clamp(0, ModelConfig.maxHunger),
      energy: (_pou!.energy + effect.energy).clamp(0, ModelConfig.maxEnergy),
      happiness: (_pou!.happiness + effect.happiness).clamp(
        0,
        ModelConfig.maxHappiness,
      ),
      weight: (_pou!.weight + effect.weight).clamp(0, ModelConfig.maxWeight),
      stress: (_pou!.stress + effect.stress).clamp(0, ModelConfig.maxStress),
      caffeine: (_pou!.caffeine + effect.caffeine).clamp(
        0,
        ModelConfig.maxCaffeine,
      ),
      beer: (_pou!.beer + effect.beer).clamp(0, ModelConfig.maxBeer),

      experience: finalExperience,
      level: currentLevel,
      taskProgress: newTaskProgress,
      taskFailed: newTaskFailed,
    );

    await savePou(updatedPou);
    await achievementController?.updateStatistics(foodEatenIncrement: 1);
    if (item.id == 'beer') {
      await achievementController?.updateStatistics(consumedPIWOIncrement: 1);
    }
  }

  double experienceForLevel(int level) {
    return pow(level, 1.7) * 50;
  }

  Future<void> applyTimeDecay() async {
    if (_pou == null) return;

    final now = DateTime.now();
    final elapsed = now.difference(_pou!.lastUpdated);
    final minutes = elapsed.inMinutes;

    if (_pou!.taskDate != null && now.day != _pou!.taskDate!.day) {
      bool passed = false;
      if (!_pou!.taskFailed) {
        if (_pou!.taskType == 0 && _pou!.taskThresholdReached) passed = true;
        if (_pou!.taskType == 1 && _pou!.taskProgress >= _pou!.taskTarget1) {
          passed = true;
        }
        if (_pou!.taskType == 2 && _pou!.taskThresholdReached) passed = true;
        if (_pou!.taskType == 3) passed = true;
      }

      int newStress = _pou!.stress;
      int finalExp = _pou!.experience;
      int currentLevel = _pou!.level;

      if (passed) {
        final res = handleExperienceGain(80);
        finalExp = res.$1;
        currentLevel = res.$2;
        newStress = 0;
      } else {
        newStress = (newStress + 40).clamp(0, ModelConfig.maxStress);
      }

      _pou = _pou!.copyWith(
        experience: finalExp,
        level: currentLevel,
        stress: newStress,
        taskDate: null,
        taskType: -1,
        taskDescription: "Kliknij w kalendarz, aby wylosować zadanie na dziś.",
      );
      await savePou(_pou!);
      if (passed) {
        await achievementController?.updateStatistics(
          completedTasksIncrement: 1,
        );
      }
    }

    if (minutes <= 0) return;

    int newEducation = (_pou!.education - minutes).clamp(
      0,
      ModelConfig.maxEducation,
    );
    int newCleanliness = _pou!.isTakingShower
        ? (_pou!.cleanliness + (hasBubbles ? minutes * 2 : minutes)).clamp(
            0,
            ModelConfig.maxCleanliness,
          )
        : (_pou!.cleanliness - minutes).clamp(0, ModelConfig.maxCleanliness);

    bool thresholdReached = _pou!.taskThresholdReached;
    bool failed = _pou!.taskFailed;

    if (!failed) {
      if (_pou!.taskType == 0) {
        if (!thresholdReached && newEducation >= _pou!.taskTarget1) {
          thresholdReached = true;
        }
        if (thresholdReached && newEducation < _pou!.taskTarget1) failed = true;
      } else if (_pou!.taskType == 2) {
        if (!thresholdReached && newCleanliness >= _pou!.taskTarget1) {
          thresholdReached = true;
        }
        if (thresholdReached && newCleanliness < _pou!.taskTarget1) {
          failed = true;
        }
      }
    }

    int newHunger = (_pou!.hunger - minutes).clamp(0, ModelConfig.maxHunger);
    int newWeight = _pou!.weight;
    int newHp = _pou!.hp;
    int newHappiness = (_pou!.happiness - minutes).clamp(0, ModelConfig.maxHappiness);

    const int starvationThreshold = 30;

    if (newHunger < starvationThreshold) {
      double starvationSeverity = (starvationThreshold - newHunger) / starvationThreshold;
      int weightLoss = (minutes * starvationSeverity).ceil();
      newWeight = (newWeight - weightLoss).clamp(0, ModelConfig.maxWeight);

      if (newHunger == 0) {
        newHp = (newHp - (minutes * 2)).clamp(0, ModelConfig.maxHp);
        newHappiness = (newHappiness - (minutes * 2)).clamp(0, ModelConfig.maxHappiness);
      }
    }

    if (newWeight > 110 || newWeight < 55) {
      newHp = (newHp - minutes).clamp(0, ModelConfig.maxHp);
    }

    final updatedPou = _pou!.copyWith(
      hunger: newHunger,
      happiness: newHappiness,
      weight: newWeight,
      hp: newHp,

      energy: _pou!.isSleeping
          ? (_pou!.energy + minutes).clamp(0, ModelConfig.maxEnergy)
          : (_pou!.energy - minutes).clamp(0, ModelConfig.maxEnergy),

      cleanliness: _pou!.isTakingShower
          ? (_pou!.cleanliness + (hasBubbles ? minutes * 2 : minutes)).clamp(
        0,
        ModelConfig.maxCleanliness,
      )
          : (_pou!.cleanliness - minutes).clamp(0, ModelConfig.maxCleanliness),

      education: (_pou!.education - minutes).clamp(0, ModelConfig.maxEducation),

      stress: () {
        final bool isRelaxing =
            _pou!.isSleeping ||
                _pou!.happiness > ModelConfig.relaxHappinessThreshold;
        final bool highCaffeine =
            _pou!.caffeine > ModelConfig.stressHighCaffeineThreshold;
        final bool lowBeer = _pou!.beer < ModelConfig.stressLowBeerThreshold;
        final int stressMultiplier =
            1 + (highCaffeine ? 2 : 0) + (lowBeer ? 1 : 0);
        return isRelaxing
            ? (_pou!.stress - minutes ~/ ModelConfig.stressDecayDivisor).clamp(
          0,
          ModelConfig.maxStress,
        )
            : (_pou!.stress +
            (minutes * stressMultiplier) ~/
                ModelConfig.stressDecayDivisor)
            .clamp(0, ModelConfig.maxStress);
      }(),

      caffeine: (_pou!.caffeine - minutes).clamp(0, ModelConfig.maxCaffeine),
      beer:
      (_pou!.beer -
          minutes *
              ModelConfig.beerDecayMultiplier ~/
              ModelConfig.beerDecayDivisor)
          .clamp(0, ModelConfig.maxBeer),

      isSleeping: _pou!.energy >= ModelConfig.maxEnergy
          ? false
          : _pou!.isSleeping,
      lastUpdated: now,

      taskThresholdReached: thresholdReached,
      taskFailed: failed,
    );

    await savePou(updatedPou);
  }

  Future<void> receiveGameRewards(
    int money,
    int experience, {
    int educationGain = 0,
  }) async {
    if (_pou == null) return;

    await applyTimeDecay();

    final (finalExperience, currentLevel) = handleExperienceGain(experience);

    int totalEducation = _pou!.education + educationGain;
    int excessEducation = 0;

    if (totalEducation > ModelConfig.maxEducation) {
      excessEducation = totalEducation - ModelConfig.maxEducation;
    }

    int newTaskProgress = _pou!.taskProgress;
    if (_pou!.taskType == 1 && money > 0) {
      newTaskProgress += money;
    }

    final updatedPou = _pou!.copyWith(
      money: _pou!.money + money,
      education: totalEducation.clamp(0, ModelConfig.maxEducation),
      energy: (_pou!.energy - excessEducation).clamp(0, ModelConfig.maxEnergy),

      level: currentLevel,
      experience: finalExperience,
      lastUpdated: DateTime.now(),
      taskProgress: newTaskProgress,
    );

    await savePou(updatedPou);
  }

  Future<void> switchSleepState(bool? sleeps) async {
    if (_pou == null) return;

    sleeps ??= !_pou!.isSleeping;

    await applyTimeDecay();

    final updatedPou = _pou!.copyWith(
      isSleeping: sleeps,
      lastUpdated: DateTime.now(),
    );

    await savePou(updatedPou);
  }

  Future<void> switchShowerState(bool? shower) async {
    if (_pou == null) return;

    shower ??= !_pou!.isTakingShower;

    if (!shower) {
      hasBubbles = false;
    }

    final startedShower = shower && !_pou!.isTakingShower;

    await applyTimeDecay();

    final updatedPou = _pou!.copyWith(
      isTakingShower: shower,
      lastUpdated: DateTime.now(),
    );

    await savePou(updatedPou);
    if (startedShower) {
      await achievementController?.updateStatistics(showersTakenIncrement: 1);
    }
  }

  Future<void> assignNewDailyTask() async {
    if (_pou == null ||
        (_pou!.taskDate != null && _pou!.taskDate!.day == DateTime.now().day)) {
      return;
    }

    final now = DateTime.now();

    if (now.hour >= 16) {
      final updatedPou = _pou!.copyWith(
        taskDate: now,
        taskType: -1,
        taskTarget1: 0,
        taskTarget2: 0,
        taskDescription: "Jest już po 16:00, zadanie nie jest dostępne",
        taskProgress: 0,
        taskThresholdReached: false,
        taskFailed: true,
      );
      await savePou(updatedPou);
      return;
    }

    final taskData = DailyTaskGenerator.generateTask();
    bool thresholdReached = false;

    if (taskData.type == 0 && _pou!.education >= taskData.target1) {
      thresholdReached = true;
    }
    if (taskData.type == 2 && _pou!.cleanliness >= taskData.target1) {
      thresholdReached = true;
    }

    final updatedPou = _pou!.copyWith(
      taskDate: now,
      taskType: taskData.type,
      taskTarget1: taskData.target1,
      taskTarget2: taskData.target2,
      taskDescription: taskData.description,
      taskProgress: 0,
      taskThresholdReached: thresholdReached,
      taskFailed: false,
    );
    await savePou(updatedPou);
  }

  @override
  void dispose() {
    _gameTickTimer?.cancel();
    super.dispose();
  }
}
