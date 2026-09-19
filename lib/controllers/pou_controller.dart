import 'package:flutter/cupertino.dart';
import 'package:pou_student/models/item/consumable_item.dart';
import 'dart:math';

import '../models/pou.dart';
import '../repositories/pou_repository.dart';
import 'inventory_controller.dart';
import 'package:pou_student/widgets/hunger_animation.dart';
import '../config/model_config.dart';

class PouController extends ChangeNotifier {
  final PouRepository repository;
  InventoryController? inventoryController;

  Pou? _pou;

  Pou? get pou => _pou;

  bool hasBubbles = false;

  PouController(this.repository, {this.inventoryController});

  void setBubblesState(bool state) {
    if (hasBubbles != state) {
      hasBubbles = state;
      notifyListeners();
    }
  }

  Future<void> loadPou() async {
    _pou = await repository.getOrCreatePou();
    
    await applyTimeDecay();

    notifyListeners();
  }

  Future<void> savePou(Pou pou) async {
    _pou = pou;
    await repository.savePou(pou);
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

    if (_pou!.hp < 50) {
      layers.add(
          Image.asset('lib/assets/images/student/student_sick.png')
      );
    }

    if (_pou!.hunger < 30) {
      layers.add(const HungerAnimation());
    }

    if (_pou!.energy < 20) {
      layers.add(
          Image.asset('lib/assets/images/student/student_tired.png')
      );
    }

    if (_pou!.cleanliness < 30) {
      layers.add(
          Image.asset('lib/assets/images/student/student_dirty.png')
      );
    }

    if (_pou!.happiness < 40) {
      layers.add(
          Image.asset('lib/assets/images/student/student_sad.png')
      );
    }

    return layers;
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

    final effect = item.effect;

    final (finalExperience, currentLevel) = handleExperienceGain(effect.experience);

    final updatedPou = _pou!.copyWith(
      hp: (_pou!.hp + effect.hp).clamp(0, ModelConfig.maxHp),
      hunger: (_pou!.hunger + effect.hunger).clamp(0, ModelConfig.maxHunger),
      energy: (_pou!.energy + effect.energy).clamp(0, ModelConfig.maxEnergy),
      happiness: (_pou!.happiness + effect.happiness).clamp(0, ModelConfig.maxHappiness),
      weight: (_pou!.weight + effect.weight).clamp(0, ModelConfig.maxWeight),

      experience: finalExperience,
      level: currentLevel,
    );

    await savePou(updatedPou);
  }

  double experienceForLevel(int level) {
    return pow(level, 1.7) * 50;
  }

  Future<void> applyTimeDecay() async {
    if (_pou == null) return;

    final now = DateTime.now();
    final elapsed = now.difference(_pou!.lastUpdated);
    final minutes = elapsed.inMinutes;

    if (minutes <= 0) return;

    final updatedPou = _pou!.copyWith(
      hunger: (_pou!.hunger - minutes).clamp(0, ModelConfig.maxHunger),
      happiness: (_pou!.happiness - minutes).clamp(0, ModelConfig.maxHappiness),

      energy: _pou!.isSleeping
          ? (_pou!.energy + minutes).clamp(0, ModelConfig.maxEnergy)
          : (_pou!.energy - minutes).clamp(0, ModelConfig.maxEnergy),

      cleanliness: _pou!.isTakingShower
          ? (_pou!.cleanliness + (hasBubbles ? minutes * 2 : minutes)).clamp(0, ModelConfig.maxCleanliness)
          : (_pou!.cleanliness - minutes).clamp(0, ModelConfig.maxCleanliness),

      education: _pou!.isLearning
          ? (_pou!.education + minutes).clamp(0, ModelConfig.maxEducation)
          : (_pou!.education - minutes).clamp(0,ModelConfig.maxEducation),

      isSleeping: _pou!.energy >= ModelConfig.maxEnergy ? false : _pou!.isSleeping,
      lastUpdated: now,
    );

    await savePou(updatedPou);
  }

  Future<void> receiveGameRewards(int money, int experience) async {
    if (_pou == null) return;

    applyTimeDecay();

    final (finalExperience, currentLevel) = handleExperienceGain(experience);

    final updatedPou = _pou!.copyWith(
      money: _pou!.money + money,
      level: currentLevel,
      experience: finalExperience,
      lastUpdated: DateTime.now(),
    );
    
    await savePou(updatedPou);
  }

  Future<void> switchSleepState(bool? sleeps) async {
    if (_pou == null) return;

    sleeps ??= !_pou!.isSleeping;

    applyTimeDecay();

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

    applyTimeDecay();

    final updatedPou = _pou!.copyWith(
      isTakingShower: shower,
      lastUpdated: DateTime.now(),
    );

    await savePou(updatedPou);
  }

  Future<void> switchLearnState(bool? learn) async {
    if (_pou == null) return;

    learn ??= !_pou!.isLearning;

    applyTimeDecay();

    final updatedPou = _pou!.copyWith(
      isLearning: learn,
      lastUpdated: DateTime.now(),
    );

    await savePou(updatedPou);
  }
}