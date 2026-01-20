import 'package:flutter/material.dart';

enum GameLevel { easy, medium, hard }

class Stat {
  int correct;
  int wrong;

  Stat({this.correct = 0, this.wrong = 0});
}

/// ---------------- COLOR GAME DAILY ----------------
class ColorGameDailyStat {
  final String date;
  int maxStage;

  ColorGameDailyStat({
    required this.date,
    required this.maxStage,
  });
}

/// ---------------- SINGLETON ----------------
class Gamedata extends ChangeNotifier {
  Gamedata._();
  static final Gamedata instance = Gamedata._();

  /// 🧠 Memory Game
  final Map<GameLevel, Stat> stats = {
    GameLevel.easy: Stat(),
    GameLevel.medium: Stat(),
    GameLevel.hard: Stat(),
  };

  void addCorrect(GameLevel level) {
    stats[level]!.correct++;
    notifyListeners();
  }

  void addWrong(GameLevel level) {
    stats[level]!.wrong++;
    notifyListeners();
  }

  /// ✅ เพิ่มกลับมาแก้ error
  void resetLevel(GameLevel level) {
    stats[level] = Stat();
    notifyListeners();
  }

  /// 🎨 Color Game (รายวัน)
  final List<ColorGameDailyStat> colorGameHistory = [];

  void updateColorGameStage(int stage) {
    final today = _todayKey();

    final index =
        colorGameHistory.indexWhere((e) => e.date == today);

    if (index == -1) {
      colorGameHistory.add(
        ColorGameDailyStat(date: today, maxStage: stage),
      );
    } else {
      if (stage > colorGameHistory[index].maxStage) {
        colorGameHistory[index].maxStage = stage;
      }
    }

    notifyListeners();
  }

  String _todayKey() {
    final now = DateTime.now();
    return "${now.year}-${now.month}-${now.day}";
  }
}
