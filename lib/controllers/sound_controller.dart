import 'package:audioplayers/audioplayers.dart';
import 'dart:async';

class SoundController {
  final AudioPlayer _effectPlayer = AudioPlayer();
  final AudioPlayer _sleepPlayer = AudioPlayer();

  final AudioCache _cache = AudioCache(prefix: 'assets/');

  Future<void> initialize() async {
    _effectPlayer.setVolume(1);
    _effectPlayer.setPlaybackRate(1); 
    await _sleepPlayer.setReleaseMode(ReleaseMode.loop);
    await _sleepPlayer.setVolume(0.5);

    await Future.wait([
      _cache.load('sound_effects/lamp_switch.mp3'),
      _cache.load('sound_effects/footsteps.mp3'),
      _cache.load('sound_effects/eating.mp3'),
      _cache.load('sound_effects/purchase_success.mp3'),
      _cache.load('sound_effects/purchase_failure.mp3'),
      _cache.load('sound_effects/sleep.mp3'),
    ]);
  }

  Future<void> playEffect(String fileName) {
    return _effectPlayer.play(AssetSource('sound_effects/$fileName'));
  }

  Future<void> playEffectAndWait(String fileName) async {
    final completion = Completer<void>();
    late final StreamSubscription<void> subscription;

    subscription = _effectPlayer.onPlayerComplete.listen((_) {
      if (!completion.isCompleted) {
        completion.complete();
      }
    });

    try {
      await _effectPlayer.play(AssetSource('sound_effects/$fileName'));
      await completion.future;
    } finally {
      await subscription.cancel();
    }
  }

  Future<void> startSleepSound() async {
    if (_sleepPlayer.state == PlayerState.playing) return;

    await _sleepPlayer.play(AssetSource('sound_effects/sleep.mp3'));
  }

  Future<void> stopSleepSound() async {
    if (_sleepPlayer.state != PlayerState.stopped) {
      await _sleepPlayer.stop();
    }
  }

  Future<void> dispose() async {
    await _effectPlayer.dispose();
    await _sleepPlayer.dispose();
  }

}