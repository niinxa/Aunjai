import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Game_data.dart';
import 'package:audioplayers/audioplayers.dart';

class ColorGamePage extends StatefulWidget {
  const ColorGamePage({super.key});

  @override
  State<ColorGamePage> createState() => _ColorGameState();
}

class _ColorGameState extends State<ColorGamePage> {
  final gamedata = Gamedata.instance;

  final List<Color> availableColors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
  ];

  final Random _random = Random();

  final AudioPlayer _audioPlayer = AudioPlayer();

  List<Color> sequence = [];
  List<Color> userInput = [];

  bool isShowingSequence = true;
  String message = "จำลำดับสีให้ได้นะ 😊";
  int level = 1; // ด่าน
  Color? highlightedColor;

  @override
  void initState() {
    super.initState();
    startGame();
  }

  void startGame() {
    sequence.clear();
    userInput.clear();
    level = 1;
    message = "จำลำดับสีให้ได้นะ 😊";
    _addNewColor();
  }

  void _addNewColor() {
    sequence.add(availableColors[_random.nextInt(availableColors.length)]);
    _showSequence();
  }

  Future<void> _showSequence() async {
    setState(() {
      isShowingSequence = true;
      highlightedColor = null;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    for (final color in sequence) {
      // เล่นเสียง
      await _audioPlayer.play(AssetSource('sound/pop-94319.mp3'));
      setState(() => highlightedColor = color);
      await Future.delayed(const Duration(milliseconds: 700));

      setState(() => highlightedColor = null);
      await Future.delayed(const Duration(milliseconds: 300));
    }

    setState(() {
      isShowingSequence = false;
      userInput.clear();
      message = "กดสีตามลำดับได้เลย 👍";
    });
  }

  void _onColorPressed(Color color) {
    if (isShowingSequence) return;

    userInput.add(color);

    // ❌ กดผิด
    if (userInput.last != sequence[userInput.length - 1]) {
      setState(() {
        message = "❌ ยังไม่ถูก ลองใหม่นะ";
      });

      Future.delayed(const Duration(seconds: 1), startGame);
      return;
    }

    // ✅ ผ่านด่าน
    if (userInput.length == sequence.length) {
      gamedata.updateColorGameStage(level); // บันทึกสถิติรายวัน

      if (level == 5) {
        setState(() {
          message = "🏆 ผ่านครบทุกด่านแล้ว!";
        });
        return;
      }

      setState(() {
        level++;
        message = "🎉 ผ่านด่าน $level";
      });

      Future.delayed(const Duration(seconds: 1), _addNewColor);
    }
  }

  /// ⭐ กล่องสีแบบมีเงาบอกสีที่ต้องจำ
  Widget _buildColorButton(Color color) {
  final bool isActive = highlightedColor == color;
  final bool isDimmed =
      highlightedColor != null && highlightedColor != color;

  return AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
    transform: isActive
        ? (Matrix4.identity()..translate(0.0, -6.0))
        : Matrix4.identity(),
    decoration: BoxDecoration(
      color: isActive
          ? Color.lerp(color, Colors.white, 0.12)
          : color.withOpacity(isDimmed ? 0.6 : 1),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(
            isActive ? 0.28 : 0.15,
          ),
          blurRadius: isActive ? 22 : 10,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _onColorPressed(color),
      child: const SizedBox.expand(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6FA),
      appBar: AppBar(
        title: const Text("เกมจำลำดับสี"),
        backgroundColor: const Color(0xFFEFF6FA),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "ด่าน $level / 5",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: availableColors
                  .map((c) => _buildColorButton(c))
                  .toList(),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: startGame,
              child: const Text("เริ่มใหม่"),
            ),
          ],
        ),
      ),
    );
  }
}