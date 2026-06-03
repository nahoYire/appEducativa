import 'package:flutter/material.dart';

class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  TtsService._internal();

  // El asistente de voz ha sido desactivado permanentemente.
  Future<void> init() async {}
  Future<void> speak(BuildContext context, String text) async {}
  Future<void> stop() async {}
}
