import 'package:flutter/material.dart';
import 'package:flutter_application_1/Memorygame.dart';
import 'Game_data.dart';

class LevelPage extends StatelessWidget {
  const LevelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เลือกระดับความยาก')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _levelButton(context, 'ง่าย', GameLevel.easy),
            _levelButton(context, 'ปานกลาง', GameLevel.medium),
            _levelButton(context, 'ยาก', GameLevel.hard),
          ],
        ),
      ),
    );
  }

  Widget _levelButton(BuildContext context, String text, GameLevel level) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(minimumSize: const Size(220, 55)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MemoryGamePage(level: level)),
          );
        },
        child: Text(text, style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}
