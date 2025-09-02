import 'package:flutter/material.dart';

class MaskScreen extends StatelessWidget {
  const MaskScreen({super.key});

  void _showRegisterDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final usnController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Mask Registration",
          style: TextStyle(color: Colors.teal),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Colors.teal),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.tealAccent),
                  ),
                ),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: Colors.teal),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.tealAccent),
                  ),
                ),
              ),
              TextField(
                controller: usnController,
                decoration: const InputDecoration(
                  labelText: "USN",
                  labelStyle: TextStyle(color: Colors.teal),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.tealAccent),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.teal)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.tealAccent,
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
      {"event": "Drama Night", "winner": "Act Squad", "icon": Icons.theater_comedy},
      {"event": "Art Battle", "winner": "Creative Souls", "icon": Icons.brush},
      {"event": "Stage Play Fest", "winner": "Drama Kings", "icon": Icons.masks},
      {"event": "Mime Challenge", "winner": "Silent Faces", "icon": Icons.face_retouching_natural},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mask Club"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250, // bigger height
              width: double.infinity, // full width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.tealAccent, Colors.teal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Image.asset(
                "assets/clubs/mask.png",
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Mask is the Art & Drama Club — unleash your creativity with acting, stage plays, and art.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.tealAccent,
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
              "Recent Winners 🎭",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            Column(
              children: recentWinners
                  .map(
                    (winner) => Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: Colors.teal[50],
                      child: ListTile(
                        leading: Icon(
                          winner["icon"] as IconData,
                          color: Colors.teal,
                        ),
                        title: Text(
                          winner["event"] as String,
                          style: const TextStyle(
                            color: Colors.teal,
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
