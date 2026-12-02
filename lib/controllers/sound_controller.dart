import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';

class SoundController {
  final AudioPlayer _effectPlayer = AudioPlayer();
  final AudioPlayer _sleepPlayer = AudioPlayer();
  final AudioPlayer _showerPlayer = AudioPlayer();

  final AudioCache _cache = AudioCache(prefix: 'assets/');

  SoundController() {
    _effectPlayer.audioCache = _cache;
    _sleepPlayer.audioCache = _cache;
    _showerPlayer.audioCache = _cache;
  }

  /// Never throws: sounds are optional and load again when first played.
  Future<void> initialize() async {
    try {
      await _prepare();
    } catch (error, stackTrace) {
      debugPrint('Sound setup failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> _prepare() async {
    await _effectPlayer.setVolume(1);
    await _effectPlayer.setPlaybackRate(1);
    await _sleepPlayer.setReleaseMode(ReleaseMode.loop);
    await _sleepPlayer.setVolume(0.5);
    await _showerPlayer.setReleaseMode(ReleaseMode.loop);
    await Future.wait([
      _cache.load('sound_effects/lamp_switch.mp3'),
      _cache.load('sound_effects/eating.mp3'),
      _cache.load('sound_effects/purchase_success.mp3'),
      _cache.load('sound_effects/purchase_failure.mp3'),
      _cache.load('sound_effects/sleep.mp3'),
      _cache.load('sound_effects/soap.mp3'),
      _cache.load('sound_effects/bath.mp3'),
      _cache.load('sound_effects/swim.mp3'),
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

  Future<void> startShowerSound() async {
    if (_showerPlayer.state == PlayerState.playing) return;

    await _showerPlayer.play(AssetSource('sound_effects/bath.mp3'));
  }

  Future<void> stopShowerSound() async {
    if (_showerPlayer.state != PlayerState.stopped) {
      await _showerPlayer.stop();
    }
  }

  Future<void> dispose() async {
    await _effectPlayer.dispose();
    await _sleepPlayer.dispose();
    await _showerPlayer.dispose();
  }
}
