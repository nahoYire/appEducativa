import 'package:flutter/material.dart';

class SoundService {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  // Todos los métodos de sonido se han vaciado para que la app sea 100% silenciosa y ligera.
  Future<void> playCorrect(BuildContext context) async {}
  Future<void> playWrong(BuildContext context) async {}
  Future<void> playClick(BuildContext context) async {}
  Future<void> startBackgroundMusic(BuildContext context) async {}
  Future<void> stopBackgroundMusic() async {}
  Future<void> updateMusicVolume(BuildContext context) async {}
}
