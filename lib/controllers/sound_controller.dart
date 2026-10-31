import 'package:audioplayers/audioplayers.dart';

class SoundController {
  final AudioPlayer _effectsPlayer = AudioPlayer();

  Future<void> playEffect(String fileName) {
    return _effectsPlayer.play(
      AssetSource('../lib/assets/sound_effects/$fileName'),
    );
  }

  Future<void> dispose() => _effectsPlayer.dispose();
}