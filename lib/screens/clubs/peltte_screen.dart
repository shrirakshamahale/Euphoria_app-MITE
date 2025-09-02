import 'package:flutter/material.dart';

class PaletteScreen extends StatelessWidget {
  const PaletteScreen({super.key});

  void _showRegisterDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final usnController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Palette Registration",
          style: TextStyle(color: Colors.purple),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Colors.purple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.purpleAccent),
                  ),
                ),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(color: Colors.purple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.purpleAccent),
                  ),
                ),
              ),
              TextField(
                controller: usnController,
                decoration: const InputDecoration(
                  labelText: "USN",
                  labelStyle: TextStyle(color: Colors.purple),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.purpleAccent),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.purple)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purpleAccent,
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
        "event": "Photo Contest",
        "winner": "Shutterbugs",
        "icon": Icons.camera_alt,
      },
      {
        "event": "Short Film Fest",
        "winner": "Frame Masters",
        "icon": Icons.videocam,
      },
      {
        "event": "Creative Capture",
        "winner": "Lens Legends",
        "icon": Icons.photo_camera,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Palette Club"),
        backgroundColor: Colors.purpleAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250, // bigger height
              width: double.infinity, // full width
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purpleAccent, Colors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Image.asset(
                "assets/clubs/peltte.png", // fixed spelling
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Palette is the Photography & Media Club — capture moments, explore creativity, and make visual stories.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.purple,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ), // bigger button
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _showRegisterDialog(context),
              icon: const Icon(Icons.app_registration, size: 24),
              label: const Text("Register"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Recent Winners 📸",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            Column(
              children: recentWinners
                  .map(
                    (winner) => Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      color: Colors.purple[50],
                      child: ListTile(
                        leading: Icon(
                          winner["icon"] as IconData,
                          color: Colors.purple,
                        ),
                        title: Text(
                          winner["event"] as String,
                          style: const TextStyle(
                            color: Colors.purple,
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
