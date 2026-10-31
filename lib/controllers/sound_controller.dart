import 'package:audioplayers/audioplayers.dart';
import 'dart:async';

class SoundController {
  final AudioPlayer _effectsPlayer = AudioPlayer();

  SoundController() {
    _effectsPlayer.setVolume(1);
    _effectsPlayer.setPlaybackRate(1); 
  }

  Future<void> playEffect(String fileName) {
    return _effectsPlayer.play(
      AssetSource('../lib/assets/sound_effects/$fileName'),
    );
  }

  Future<void> playEffectAndWait(String fileName) async {
    final completion = Completer<void>();

    late final StreamSubscription<void> subscription;
    subscription = _effectsPlayer.onPlayerComplete.listen((_) {
      if (!completion.isCompleted) {
        completion.complete();
      }
    });

    try {
      await _effectsPlayer.play(
        AssetSource('../lib/assets/sound_effects/$fileName'),
      );
      await completion.future;
    } finally {
      await subscription.cancel();
    }
  }

  Future<void> dispose() => _effectsPlayer.dispose();
}