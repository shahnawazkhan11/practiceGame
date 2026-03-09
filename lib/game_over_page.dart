import 'package:flutter/material.dart';
import 'package:practicedessert/models.dart';
import 'package:practicedessert/rankings_page.dart';

class GameOverPage extends StatelessWidget {
  final int score;
  final int time;
  final Map<Eatable, int> items;

  const GameOverPage({
    super.key,
    required this.score,
    required this.time,
    required this.items,
  });

  int itemScore(Eatable type) {
    switch (type) {
      case Eatable.baguette:
        return 10;
      case Eatable.macaron:
        return 20;
      case Eatable.puff:
        return 30;
      case Eatable.fishbone:
        return -20;
      case Eatable.bone:
        return -10;
    }
  }

  Widget buildItemRow(Eatable type, int count) {
    int value = itemScore(type);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(iconFor(type)),
              SizedBox(width: 10),
              Text("x$count"),
            ],
          ),
          Text("${count * value}"),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Game Over",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30),
              Column(
                children: items.entries.map((entry) {
                  return buildItemRow(entry.key, entry.value);
                }).toList(),
              ),
              SizedBox(height: 20),
              Text(
                "Time: $time s",
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 10),
              Text(
                "Total Score: $score",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RankingsPage(),
                    ),
                  );
                },
                child: Text("Next →"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
