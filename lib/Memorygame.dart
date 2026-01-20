import 'package:flutter/material.dart';
import 'dart:async';
import 'Game_data.dart';

class MemoryCard {
  final String id;
  final String emoji;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.emoji,
    this.isFlipped = false,
    this.isMatched = false,
  });
}

class MemoryGamePage extends StatefulWidget {
  final GameLevel level;
  const MemoryGamePage({super.key, required this.level});

  @override
  State<MemoryGamePage> createState() => _MemoryGamePageState();
}

class _MemoryGamePageState extends State<MemoryGamePage> {
  late List<MemoryCard> cards;
  final gamedata = Gamedata.instance;

  List<int> selectedIndexes = [];
  bool isChecking = false;
  int score = 0;

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    score = 0;
    selectedIndexes.clear();
    isChecking = false;
    gamedata.resetLevel(widget.level);

    int pairCount = widget.level == GameLevel.easy
        ? 3
        : widget.level == GameLevel.medium
            ? 4
            : 6;

    cards = _createCards(pairCount)..shuffle();
    setState(() {});
  }

  List<MemoryCard> _createCards(int pairCount) {
    final emojis = ['🍎', '🍌', '🍇', '🍉', '🥝', '🍓'];
    return List.generate(pairCount * 2, (index) {
      final id = (index ~/ 2).toString();
      return MemoryCard(id: id, emoji: emojis[index ~/ 2]);
    });
  }

  void _onCardTap(int index) {
    if (isChecking) return;
    if (cards[index].isFlipped || cards[index].isMatched) return;

    setState(() => cards[index].isFlipped = true);
    selectedIndexes.add(index);

    if (selectedIndexes.length == 2) _checkMatch();
  }

  void _checkMatch() {
    isChecking = true;
    final first = cards[selectedIndexes[0]];
    final second = cards[selectedIndexes[1]];

    if (first.id == second.id) {
      setState(() {
        first.isMatched = true;
        second.isMatched = true;
        score += 10;
        gamedata.addCorrect(widget.level);
      });
      _resetSelection();
    } else {
      gamedata.addWrong(widget.level);
      Timer(const Duration(seconds: 1), () {
        setState(() {
          first.isFlipped = false;
          second.isFlipped = false;
        });
        _resetSelection();
      });
    }
  }

  void _resetSelection() {
    selectedIndexes.clear();
    isChecking = false;
  }

  bool get isGameCompleted => cards.every((c) => c.isMatched);

  @override
  Widget build(BuildContext context) {
    final stat = gamedata.stats[widget.level]!;

    return Scaffold(
      appBar: AppBar(title: Text('ระดับ ${widget.level.name.toUpperCase()}')),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Text('คะแนน: $score', style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text('ถูก: ${stat.correct} | ผิด: ${stat.wrong}',
              style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cards.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemBuilder: (context, index) {
                final card = cards[index];
                return GestureDetector(
                  onTap: () => _onCardTap(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: card.isMatched
                          ? Colors.green
                          : card.isFlipped
                              ? Colors.white
                              : Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        card.isFlipped || card.isMatched ? card.emoji : '❓',
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (isGameCompleted)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('🎉 ชนะแล้ว!', style: TextStyle(fontSize: 24)),
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: ElevatedButton(
              onPressed: _initGame,
              child: const Text('เริ่มใหม่'),
            ),
          ),
        ],
      ),
    );
  }
}