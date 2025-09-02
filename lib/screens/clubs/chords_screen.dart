import 'package:flutter/material.dart';

class ChordsScreen extends StatelessWidget {
  const ChordsScreen({super.key});

  void _showRegisterDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final usnController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Chords Registration",
          style: TextStyle(color: Colors.deepPurple),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Colors.deepPurple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurpleAccent),
                  ),
                ),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: Colors.deepPurple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurpleAccent),
                  ),
                ),
              ),
              TextField(
                controller: usnController,
                decoration: const InputDecoration(
                  labelText: "USN",
                  labelStyle: TextStyle(color: Colors.deepPurple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepPurpleAccent),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.deepPurple)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurpleAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              print("Name: ${nameController.text}");
              print("Email: ${emailController.text}");
              print("USN: ${usnController.text}");
              Navigator.pop(context);
            },
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recentWinners = [
      {
        "event": "Battle of Bands",
        "winner": "Melody Makers",
        "icon": Icons.music_note,
      },
      {
        "event": "Acoustic Night",
        "winner": "Harmony Crew",
        "icon": Icons.mic,
      },
      {
        "event": "Fusion Fest",
        "winner": "Rhythm Rulers",
        "icon": Icons.library_music,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chords Club"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Bigger gradient container with image
            Container(
              height: 250, // increased height
              width: double.infinity, // full width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purpleAccent, Colors.deepPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Image.asset(
                "assets/clubs/chords.png",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Chords is the Music Club — from soulful vocals to high-energy bands. Join us to jam, compose, and perform across genres.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16), // bigger button
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _showRegisterDialog(context),
              icon: const Icon(Icons.app_registration, size: 24),
              label: const Text("Register"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Recent Winners 🎶",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            Column(
              children: recentWinners
                  .map(
                    (winner) => Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: Colors.purple[50],
                      child: ListTile(
                        leading: Icon(
                          winner["icon"] as IconData,
                          color: Colors.deepPurple,
                        ),
                        title: Text(
                          winner["event"] as String,
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Winner: ${winner["winner"]}",
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
