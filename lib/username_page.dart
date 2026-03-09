import 'package:flutter/material.dart';
import 'game_page.dart';

class Username extends StatefulWidget {
  const Username({super.key});

  @override
  State<Username> createState() => _UsernameState();
}

class _UsernameState extends State<Username> {
  final TextEditingController _controller = TextEditingController();

  void _enterGame() {
    if (_controller.text.trim().isEmpty) {
      return; // Do nothing if empty
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GamePage(username: _controller.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Username page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Enter username",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enterGame,
              child: const Text("Enter"),
            ),
          ],
        ),
      ),
    );
  }
}