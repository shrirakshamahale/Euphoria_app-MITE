import 'package:flutter/material.dart';

class RazzleScreen extends StatelessWidget {
  const RazzleScreen({super.key});

  void _showRegisterDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final usnController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Razzle Registration",
          style: TextStyle(color: Colors.orange),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Colors.orange),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: Colors.orange),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ),
              ),
              TextField(
                controller: usnController,
                decoration: const InputDecoration(
                  labelText: "USN",
                  labelStyle: TextStyle(color: Colors.orange),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.orange)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrangeAccent,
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
        "event": "Dance Fiesta",
        "winner": "Groovy Stars",
        "icon": Icons.kayaking_sharp,
      },
      {
        "event": "Magic Moves",
        "winner": "The Illusion Crew",
        "icon": Icons.auto_awesome,
      },
      {
        "event": "Rhythm Night",
        "winner": "Beat Breakers",
        "icon": Icons.music_note,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Razzle Club"),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250, // increased height
              width: double.infinity, // full width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orangeAccent, Colors.deepOrange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Image.asset(
                "assets/clubs/razzle.png",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Razzle is the Dance & Talent Club — join to showcase your dancing, magic, and fun performances.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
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
              "Recent Winners 💃",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            Column(
              children: recentWinners
                  .map(
                    (winner) => Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: Colors.orange[50],
                      child: ListTile(
                        leading: Icon(
                          winner["icon"] as IconData,
                          color: Colors.deepOrange,
                        ),
                        title: Text(
                          winner["event"] as String,
                          style: const TextStyle(
                            color: Colors.deepOrange,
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
