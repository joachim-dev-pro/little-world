import 'package:audioplayers/audioplayers.dart';


class AudioManager {
  late final AudioPlayer _musicPlayer;

  double _musicVolume = 0.35;
  bool _isInitialized = false;

  double get musicVolume => _musicVolume;

  bool get isPlaying => _musicPlayer.state == PlayerState.playing;


  Future<void> initialize() async {
    if (_isInitialized) return;

    _musicPlayer = AudioPlayer();

    await _musicPlayer.setReleaseMode(ReleaseMode.loop);
    await _musicPlayer.setVolume(_musicVolume);

    _isInitialized = true;
  }


  Future<void> playMusic(String assetPath) async {
    if (!_isInitialized) {
      await initialize();
    }

    await _musicPlayer.play(
      AssetSource(assetPath),
    );
  }


  Future<void> pauseMusic() async {
    if (!_isInitialized) return;

    await _musicPlayer.pause();
  }


  Future<void> resumeMusic() async {
    if (!_isInitialized) return;

    await _musicPlayer.resume();
  }


  Future<void> setMusicVolume(double volume) async {
    _musicVolume = volume.clamp(0.0, 1.0);

    if (_isInitialized) {
      await _musicPlayer.setVolume(_musicVolume);
    }
  }
  

  Future<void> dispose() async {
    if (!_isInitialized) return;

    await _musicPlayer.dispose();
    _isInitialized = false;
  }
}