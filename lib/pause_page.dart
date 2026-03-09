import 'package:flutter/material.dart';

class Pausepage extends StatefulWidget {
  const Pausepage({super.key});

  @override
  State<Pausepage> createState() => _PausepageState();
}

class _PausepageState extends State<Pausepage> {

  void showDialogue(BuildContext c, String m) {
    showDialog(
      context: c,
      builder: (_) => AlertDialog(
        title: Text(m),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text("Yes"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Continue"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => showDialogue(context, "Reset progress?"),
              child: const Text("Restart"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => showDialogue(context, "Quit game?"),
              child: const Text("Quit"),
            ),
          ],
        ),
      ),
    );
  }
}