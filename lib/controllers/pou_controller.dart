import 'package:flutter/foundation.dart';

import '../models/pou.dart';
import '../repositories/pou_repository.dart';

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

  void feed(int amount) {
    if (_pou == null) return;

    final updatedPou = _pou!.copyWith(
      hunger: (_pou!.hunger + amount).clamp(0, 100),
    );

    savePou(updatedPou);
  }
}