import 'package:flutter/foundation.dart';

import '../models/pou.dart';
import '../repositories/pou_repository.dart';
import '../models/inventory_item.dart';
import '../models/room_type.dart';

class PouController extends ChangeNotifier {
  final PouRepository repository;

  Pou? _pou;

  Pou? get pou => _pou;

  PouController(this.repository);

  Future<void> loadPou() async {
    _pou = await repository.getOrCreatePou();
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

  void useItem(InventoryItem inventoryItem, RoomType roomType) {
    if (_pou == null) return;

    final item = inventoryItem.item;

    final effect = item.effect;

    final updatedPou = _pou!.copyWith(
      hp: (_pou!.hp + effect.hp).clamp(0, 100),
      hunger: (_pou!.hunger + effect.hunger).clamp(0, 100),
      energy: (_pou!.energy + effect.energy).clamp(0, 100),
      happiness: (_pou!.happiness + effect.happiness).clamp(0, 100),
    );

    savePou(updatedPou);

    // TODO:
    // zmniejszyć quantity w inventory
    }
}