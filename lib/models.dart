import 'package:flutter/material.dart';

class Player {
  double x;
  double y;
  int hp;
  int timeLeft;
  int score;
  double width;
  double height;

  Player({
    required this.x,
    required this.y,
    this.hp = 3,
    this.timeLeft = 60,
    this.score = 0,
    this.width = 60,
    this.height = 60,
  });
}

enum Eatable { baguette, macaron, puff, fishbone, bone }

class Item {
  double x;
  double y;
  int value;
  int speed;
  Eatable type;

  Item({
    required this.x,
    required this.y,
    required this.value,
    required this.type,
    required this.speed,
  });
}

IconData iconFor(Eatable type) {
  switch (type) {
    case Eatable.baguette:
      return Icons.bakery_dining;
    case Eatable.macaron:
      return Icons.cake;
    case Eatable.puff:
      return Icons.cookie;
    case Eatable.fishbone:
      return Icons.set_meal;
    case Eatable.bone:
      return Icons.bolt;
  }
}
