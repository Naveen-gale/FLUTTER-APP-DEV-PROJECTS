import 'package:just_audio/just_audio.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  AudioPlayer get player => _player;

  Future<void> playSong(String url) async {
    await _player.setUrl(url);
    _player.play();
  }

  void pauseSong() {
    _player.pause();
  }

  void stopSong() {
    _player.stop();
  }
}
