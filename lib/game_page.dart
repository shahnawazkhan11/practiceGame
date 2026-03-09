import 'dart:math';

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:practicedessert/models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'game_over_page.dart';
import 'pause_page.dart';

class GamePage extends StatefulWidget {
  final String username;
  const GamePage({super.key, required this.username});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late Player player;
  List<Item> items = [];
  Map<Eatable, int> collectedItems = {};

  int score = 0;
  int hp = 3;
  int timeleft = 30;

  int _nextSpeedThreshold = 100;
  int _nextHpThreshold = 50;

  @override
  void initState() {
    super.initState();
    initGame();
  }

  Timer? fallTimer;
  Timer? spawnTimer;
  Timer? gameTimer;

  int fallspeed = 4;
  int screenWidth = 100;
  int screenHeight = 500;

  void initGame() {
    player = Player(x: 150, y: 500, width: 60, height: 60);

    startTimers();
  }

  void startTimers() {
    spawnTimer = Timer.periodic(Duration(milliseconds: 800), (_) {
      spawnItem();
    });
    fallTimer = Timer.periodic(Duration(milliseconds: 30), (_) {
      updateItems();
    });

    gameTimer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        timeleft--;
      });

      if (timeleft == 0) {
        endGame();
      }
    });

  }

  void spawnItem() {
    final random = Random();
    items.add(
      Item(
        x: random.nextDouble() * (screenWidth - 40),

        y: 0,
        value: 100,
        type: Eatable.values[random.nextInt(Eatable.values.length)],
        speed: fallspeed,
      ),
    );
  }

  void updateItems() {
    setState(() {
      items.removeWhere((item) {
        if (checkcol(item.x, item.y, player.x, player.y)) {
          applyEffect(item);
          return true;
        }

        if (item.y > screenHeight) {
          handleMiss(item);
          return true;
        }

        item.y += fallspeed;
        return false;
      });
    });
    if (hp <= 0 || timeleft <= 0) {
      endGame();
    }
  }



  void endGame() {
    fallTimer?.cancel();
    spawnTimer?.cancel();
    gameTimer?.cancel();

    saveScore(widget.username, score, timeleft);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            GameOverPage(score: score, time: timeleft, items: collectedItems),
      ),
    );
  }

  bool checkcol(double x1, double y1, double x2, double y2) {
    if (sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2)) < 35) {
      return true;
    }
    return false;
  }

  void applyEffect(Item item) {
    collectedItems[item.type] = (collectedItems[item.type] ?? 0) + 1;

    switch (item.type) {
      case Eatable.baguette:
        score += 10;
      case Eatable.macaron:
        score += 20;
      case Eatable.puff:
        score += 30;
        timeleft += 30;
      case Eatable.fishbone:
        score -= 20;
        hp--;
      case Eatable.bone:
        score -= 10;
    }

    _checkThresholds();
  }

  void _checkThresholds() {
    while (score >= _nextSpeedThreshold) {
      fallspeed++;
      _nextSpeedThreshold += 100;
    }
    while (score >= _nextHpThreshold) {
      hp++;
      _nextHpThreshold += 50;
    }
  }

  void handleMiss(Item item) {
    if (item.type == Eatable.baguette ||
        item.type == Eatable.macaron ||
        item.type == Eatable.puff) {
      hp--;
    }
  }

  Future<void> saveScore(String name, int score, int time) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList("leaderboard") ?? [];

    scores.add("$name|$score|$time");
    await prefs.setStringList("leaderboard", scores);
  }

  @override
  void dispose() {
    fallTimer?.cancel();
    spawnTimer?.cancel();
    gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width.toInt();
    screenHeight = (MediaQuery.of(context).size.height - 100).toInt();
    player.y = screenHeight - 80;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // HUD
            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Score: $score"),
                  Text("HP: $hp"),
                  Text("Time: $timeleft"),
                  IconButton(
                    icon: Icon(Icons.pause),
                    onPressed: () {
                      fallTimer?.cancel();
                      spawnTimer?.cancel();
                      gameTimer?.cancel();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Pausepage()),
                      ).then((_) {
                        startTimers();
                      });
                    },
                  ),
                ],
              ),
            ),

            // Game Area
            Expanded(
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    player.x += details.delta.dx;
                    player.x = player.x.clamp(
                      0,
                      screenWidth.toDouble() - player.width,
                    );
                  });
                },
                child: Container(
                  width: double.infinity,
                  color: Colors.black12,
                  child: Stack(
                    children: [
                      // Player
                      Positioned(
                        left: player.x,
                        top: player.y,
                        child: Icon(Icons.person, size: 50),
                      ),

                      // Falling items
                      ...items.map((item) {
                        return Positioned(
                          left: item.x,
                          top: item.y,
                          child: Icon(iconFor(item.type), size: 30),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
