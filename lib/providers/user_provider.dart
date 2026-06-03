import 'package:flutter/material.dart';
import '../services/database_service.dart';

class UserProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  int _level = 1;
  int _stars = 0;
  int _coins = 0;
  String _name = '';
  List<String> _unlockedItems = ['🐘'];
  String _currentCompanion = '🐘';

  int get level => _level;
  int get stars => _stars;
  int get coins => _coins;
  String get name => _name;
  List<String> get unlockedItems => _unlockedItems;
  String get currentCompanion => _currentCompanion;

  Future<bool> login(String name, String password) async {
    bool success = await _dbService.registerOrLogin(name, password);
    if (success) {
      _name = name;
      await _loadProgress();
      notifyListeners();
    }
    return success;
  }

  Future<void> _loadProgress() async {
    final progress = await _dbService.getProgress(_name);
    _level = progress['level'] ?? 1;
    _stars = progress['stars'] ?? 0;
    _coins = progress['coins'] ?? 0;
    _unlockedItems = await _dbService.getUnlockedItems(_name);
    _currentCompanion = await _dbService.getCompanion(_name);
    notifyListeners();
  }

  void addStars(int amount) {
    _stars += amount;
    _coins += amount;
    _checkLevelUp();
    _dbService.saveProgress(_name, _level, _stars, _coins);
    notifyListeners();
  }

  void spendCoins(int amount) {
    if (_coins >= amount) {
      _coins -= amount;
      _dbService.saveProgress(_name, _level, _stars, _coins);
      notifyListeners();
    }
  }

  void unlockItem(String item) {
    if (!_unlockedItems.contains(item)) {
      _unlockedItems.add(item);
      _dbService.saveUnlockedItems(_name, _unlockedItems);
      notifyListeners();
    }
  }

  void setCompanion(String item) {
    if (_unlockedItems.contains(item)) {
      _currentCompanion = item;
      _dbService.saveCompanion(_name, item);
      notifyListeners();
    }
  }

  void _checkLevelUp() {
    int newLevel = (_stars ~/ 50) + 1;
    if (newLevel > _level) {
      _level = newLevel;
    }
  }

  int _totalQuestionsSolved = 0;
  int _correctAnswers = 0;
  int get totalQuestionsSolved => _totalQuestionsSolved;
  int get correctAnswers => _correctAnswers;

  void addStats(int total, int correct) {
    _totalQuestionsSolved += total;
    _correctAnswers += correct;
    notifyListeners();
  }
}
