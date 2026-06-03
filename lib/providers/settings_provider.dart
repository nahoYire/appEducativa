import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  bool _bgMusicEnabled = true;
  bool _soundEffectsEnabled = true;
  bool _guideVoiceEnabled = true;

  bool get bgMusicEnabled => _bgMusicEnabled;
  bool get soundEffectsEnabled => _soundEffectsEnabled;
  bool get guideVoiceEnabled => _guideVoiceEnabled;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _bgMusicEnabled = prefs.getBool('bgMusic') ?? true;
    _soundEffectsEnabled = prefs.getBool('soundEffects') ?? true;
    _guideVoiceEnabled = prefs.getBool('guideVoice') ?? true;
    notifyListeners();
  }

  void toggleBgMusic(bool value) async {
    _bgMusicEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('bgMusic', value);
    notifyListeners();
  }

  void toggleSoundEffects(bool value) async {
    _soundEffectsEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundEffects', value);
    notifyListeners();
  }

  void toggleGuideVoice(bool value) async {
    _guideVoiceEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('guideVoice', value);
    notifyListeners();
  }
}
