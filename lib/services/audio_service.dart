import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playWelcomeAudio() async {
    await _player.stop();

    await _player.play(
      AssetSource('audio/welcome.mp3'),
    );
  }
}