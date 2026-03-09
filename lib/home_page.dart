import 'package:flutter/material.dart';
import 'package:practicedessert/username_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  void _enterUsernamePage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Username()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Username page")),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "French Dessert Collector",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enterUsernamePage,
              child: const Text("Game Start"),
            ),
          ],
        ),
      ),
    );
  }
}
