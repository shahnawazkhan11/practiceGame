import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'username_page.dart';

class RankingsPage extends StatefulWidget {
  const RankingsPage({super.key});

  @override
  State<RankingsPage> createState() => _RankingsPageState();
}

class _RankingsPageState extends State<RankingsPage> {
  List<Map<String, dynamic>> scores = [];

  @override
  void initState() {
    super.initState();
    loadScores();
  }

  Future<void> loadScores() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> records = prefs.getStringList("leaderboard") ?? [];

    scores = records.map((r) {
      var parts = r.split("|");

      return {
        "name": parts[0],
        "score": int.parse(parts[1]),
        "time": int.parse(parts[2]),
      };
    }).toList();

    scores.sort((a, b) => b["score"].compareTo(a["score"]));

    setState(() {});
  }

  Widget buildRow(int index) {
    final s = scores[index];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("${index + 1}"),
        Text(s["name"]),
        Text("${s["time"]}s"),
        Text("${s["score"]}"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            children: [
              Text("Rankings", style: TextStyle(fontSize: 30)),

              SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: scores.length,
                  itemBuilder: (context, index) {
                    return buildRow(index);
                  },
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Username()),
                  );
                },

                child: Text("Tap To Retry"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
