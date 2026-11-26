import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'dart:async';

import '../models/all_items.dart';
import '../models/clothes_item.dart';
import '../models/pou.dart';
import '../models/item/consumable_item.dart';
import '../repositories/pou_repository.dart';

import '../config/model_config.dart';

import '../widgets/hunger_animation.dart';
import '../widgets/student/shake_widget.dart';
import '../helpers/daily_task_generator.dart';
import '../helpers/notification_service.dart';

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

  List<Widget> getStudentLayers({bool isBiting = false}) {
    if (isBiting) {
      return [
        Image.asset('assets/images/student/bite.png', fit: BoxFit.contain),
        ..._getClothesLayers(isBiting: true),
      ];
    }

    if (pou == null) return [];

    final layers = <Widget>[
      Image.asset(
        'assets/images/student/student_lump.png',
        fit: BoxFit.contain,
      ),
    ];

    if (_pou!.hp < ModelConfig.layerHpThreshold) {
      layers.add(Image.asset('assets/images/student/student_sick.png'));
    }

    if (_pou!.hunger < ModelConfig.layerHungerThreshold) {
      layers.add(const HungerAnimation());
    }

    if (_pou!.energy < ModelConfig.layerEnergyThreshold) {
      layers.add(Image.asset('assets/images/student/student_tired.png'));
    }

    if (_pou!.cleanliness < ModelConfig.layerCleanlinessThreshold) {
      layers.add(Image.asset('assets/images/student/student_dirty.png'));
    }

    if (_pou!.happiness < ModelConfig.layerHappinessThreshold) {
      layers.add(Image.asset('assets/images/student/student_sad.png'));
    }

    if (_pou!.caffeine > ModelConfig.stressHighCaffeineThreshold) {
      // TODO: Dodać grafikę nakofeinowanego studenta
      layers.add(Image.asset('assets/images/student/student_caffeinated.png'));
    }

    if (_pou!.beer > ModelConfig.layerBeerDrunkThreshold) {
      // TODO: Dodać grafikę pijanego studenta
      layers.add(Image.asset('assets/images/student/student_drunk.png'));
    }

    if (_pou!.beer < ModelConfig.stressLowBeerThreshold) {
      // TODO: Dodać grafikę za mało pijanego studenta
      layers.add(Image.asset('assets/images/student/student_sober.png'));
    }

    final bool isHighlyStressed =
        _pou!.stress > ModelConfig.layerStressThreshold;

    //Clothes--------------
    final clothesLayers = _getClothesLayers();

    if (_pou!.equippedTshirtId != null) {
      final tshirt = itemCatalog[_pou!.equippedTshirtId!];
      if (tshirt != null) {
        clothesLayers.add(Image.asset(tshirt.imagePath));
      }
    }

    if (_pou!.equippedHoodieId != null) {
      final hoodie = itemCatalog[_pou!.equippedHoodieId!];
      if (hoodie != null) {
        clothesLayers.add(Image.asset(hoodie.imagePath));
      }
    }

    if (_pou!.equippedHatId != null) {
      final hat = itemCatalog[_pou!.equippedHatId!];
      if (hat != null) {
        clothesLayers.add(Image.asset(hat.imagePath));
      }
    }
    //---------------------

    return [
      ShakeWidget(
        isShaking: isHighlyStressed,
        child: Stack(
          alignment: Alignment.center,
          children: [...layers, ...clothesLayers],
        ),
      ),
    ];
  }

  List<Widget> _getClothesLayers({bool isBiting = false}) {
    final student = _pou;
    if (student == null) return [];

    final orderedEquippedIds = [
      student.equippedShoesId,
      student.equippedPantsId,
      student.equippedTshirtId,
      student.equippedHoodieId,
      student.equippedJacketId,
      student.equippedHatId,
    ];

    final clothesLayers = <Widget>[];
    for (final itemId in orderedEquippedIds) {
      final item = itemCatalog[itemId];
      if (item is ClothesItem) {
        final assetPath = isBiting
            ? item.assetPath.replaceFirst(RegExp(r'\.png$'), '_bite.png')
            : item.assetPath;
        clothesLayers.add(
          Image.asset(assetPath, fit: isBiting ? BoxFit.contain : null),
        );
      }
    }
    return clothesLayers;
  }

  //items equipped----------------
  bool isItemEquipped(ClothesItem item) {
    if (_pou == null) return false;
    switch (item.category) {
      case ClothesCategory.hats:
        return _pou!.equippedHatId == item.id;
      case ClothesCategory.tShirts:
        return _pou!.equippedTshirtId == item.id;
      case ClothesCategory.hoodies:
        return _pou!.equippedHoodieId == item.id;
      case ClothesCategory.jackets:
        return _pou!.equippedJacketId == item.id;
      case ClothesCategory.pants:
        return _pou!.equippedPantsId == item.id;
      case ClothesCategory.shoes:
        return _pou!.equippedShoesId == item.id;
    }
  }

  Future<void> toggleClothingItem(ClothesItem item) async {
    if (_pou == null) return;

    final alreadyEquipped = isItemEquipped(item);
    Pou updatedPou = _pou!;

    switch (item.category) {
      case ClothesCategory.hats:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearHat: true)
            : _pou!.copyWith(equippedHatId: item.id);
        break;
      case ClothesCategory.tShirts:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearTshirt: true)
            : _pou!.copyWith(equippedTshirtId: item.id);
        break;
      case ClothesCategory.hoodies:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearHoodie: true)
            : _pou!.copyWith(equippedHoodieId: item.id);
        break;
      case ClothesCategory.jackets:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearJacket: true)
            : _pou!.copyWith(equippedJacketId: item.id);
        break;
      case ClothesCategory.pants:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearPants: true)
            : _pou!.copyWith(equippedPantsId: item.id);
        break;
      case ClothesCategory.shoes:
        updatedPou = alreadyEquipped
            ? _pou!.copyWith(clearShoes: true)
            : _pou!.copyWith(equippedShoesId: item.id);
        break;
    }

    await savePou(updatedPou);
  }
  //-----------------------------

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

  //aux method
  bool isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  Future<void> applyTimeDecay() async {
    if (_pou == null) return;

    final now = DateTime.now();
    final minutesElapsed = now.difference(_pou!.lastUpdated).inMinutes;

    if (minutesElapsed <= 0) return;

    if (_pou!.taskDate != null && !isSameDay(_pou!.taskDate!, now)) {
      bool passed = false;

      if (!_pou!.taskFailed) {
        if (_pou!.taskType == 0 && _pou!.taskThresholdReached) {
          passed = true;
        }
        if (_pou!.taskType == 1 && _pou!.taskProgress >= _pou!.taskTarget1) {
          passed = true;
        }
        if (_pou!.taskType == 2 && _pou!.taskThresholdReached) {
          passed = true;
        }
        if (_pou!.taskType == 3) {
          passed = true;
        }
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
        clearTaskDate: true,
        taskType: -1,
        taskTarget1: 0,
        taskTarget2: 0,
        taskProgress: 0,
        taskThresholdReached: false,
        taskFailed: false,
        taskDescription: "Kliknij w kalendarz, aby wylosować zadanie na dziś.",
      );
      await savePou(_pou!);
      if (passed) {
        await achievementController?.updateStatistics(
          completedTasksIncrement: 1,
        );
      }
    }

    if (minutesElapsed <= 0) return;

    const int timeModerator = 6;

    int newEducation =
        (_pou!.education -
                (TimeDecayConfig.educationDecay *
                    minutesElapsed ~/
                    timeModerator))
            .clamp(0, ModelConfig.maxEducation);
    int newCleanliness = _pou!.isTakingShower
        ? (_pou!.cleanliness +
                  (hasBubbles ? minutesElapsed * 5 : minutesElapsed))
              .clamp(0, ModelConfig.maxCleanliness)
        : (_pou!.cleanliness -
                  TimeDecayConfig.cleanlinessDecay *
                      minutesElapsed ~/
                      timeModerator)
              .clamp(0, ModelConfig.maxCleanliness);

    bool thresholdReached = _pou!.taskThresholdReached;
    bool failed = _pou!.taskFailed;

    if (!failed) {
      if (_pou!.taskType == 0) {
        if (!thresholdReached && newEducation >= _pou!.taskTarget1) {
          thresholdReached = true;
        }
        if (thresholdReached && newEducation < _pou!.taskTarget1) {
          failed = true;
        }
      } else if (_pou!.taskType == 2) {
        if (!thresholdReached && newCleanliness >= _pou!.taskTarget1) {
          thresholdReached = true;
        }
        if (thresholdReached && newCleanliness < _pou!.taskTarget1) {
          failed = true;
        }
      }
    }

    int newHunger =
        (_pou!.hunger -
                (TimeDecayConfig.hungerDecay * minutesElapsed ~/ timeModerator))
            .clamp(0, ModelConfig.maxHunger);
    int newWeight = _pou!.weight;
    int newHp = _pou!.hp;
    int newHappiness =
        (_pou!.happiness -
                (TimeDecayConfig.happinessDecay *
                    minutesElapsed ~/
                    timeModerator))
            .clamp(0, ModelConfig.maxHappiness);

    if (newHunger < ModelConfig.starvationThreshold) {
      double starvationSeverity =
          (ModelConfig.starvationThreshold - newHunger) /
          ModelConfig.starvationThreshold;
      int weightLoss = ((minutesElapsed * starvationSeverity) / 20).ceil();
      newWeight = (newWeight - weightLoss).clamp(30, ModelConfig.maxWeight);

      if (newHunger == 0) {
        newHp = (newHp - (minutesElapsed ~/ 20)).clamp(0, ModelConfig.maxHp);
        newHappiness = (newHappiness - (minutesElapsed ~/ 10)).clamp(
          0,
          ModelConfig.maxHappiness,
        );
      }
    }

    if (newWeight > 110 || newWeight < 55) {
      newHp = (newHp - (minutesElapsed ~/ 10)).clamp(0, ModelConfig.maxHp);
    }

    final updatedPou = _pou!.copyWith(
      hunger: newHunger,
      happiness: newHappiness,
      weight: newWeight,
      hp: newHp,

      energy: _pou!.isSleeping
          ? (_pou!.energy + (TimeDecayConfig.energyDecay * minutesElapsed * 5))
                .clamp(0, ModelConfig.maxEnergy)
          : (_pou!.energy -
                    (TimeDecayConfig.energyDecay *
                        minutesElapsed ~/
                        timeModerator))
                .clamp(0, ModelConfig.maxEnergy),

      cleanliness: newCleanliness,
      education: newEducation,

      stress: _handleStressDecay(_pou!, minutesElapsed),
      caffeine: (_pou!.caffeine - minutesElapsed).clamp(
        0,
        ModelConfig.maxCaffeine,
      ),
      beer:
          (_pou!.beer -
                  minutesElapsed *
                      TimeDecayConfig.beerDecayMultiplier ~/
                      TimeDecayConfig.beerDecayDivisor)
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

  //stress decay
  int _handleStressDecay(Pou pou, int minutesElapsed) {
    final bool isRelaxing =
        _pou!.isSleeping ||
        _pou!.happiness > ModelConfig.relaxHappinessThreshold;
    final bool highCaffeine =
        _pou!.caffeine > ModelConfig.stressHighCaffeineThreshold;
    final bool lowBeer = _pou!.beer < ModelConfig.stressLowBeerThreshold;

    final int stressMultiplier = 1 + (highCaffeine ? 2 : 0) + (lowBeer ? 1 : 0);
    return isRelaxing
        ? (_pou!.stress - minutesElapsed ~/ TimeDecayConfig.stressDecayDivisor)
              .clamp(0, ModelConfig.maxStress)
        : (_pou!.stress +
                  (minutesElapsed * stressMultiplier) ~/
                      TimeDecayConfig.stressDecayDivisor)
              .clamp(0, ModelConfig.maxStress);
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
    if (_pou == null) return;

    await applyTimeDecay();

    final now = DateTime.now();

    if (_pou!.taskDate != null && isSameDay(_pou!.taskDate!, now)) {
      return;
    }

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
