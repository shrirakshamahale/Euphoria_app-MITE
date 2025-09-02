import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final String profileImage;

  const ProfileScreen({super.key, this.profileImage = "assets/profile.png"});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool showActions = false;

  // Dummy registered competitions
  final List<Map<String, dynamic>> registeredCompetitions = [
    {
      "title": "Hackathon 2025",
      "img": "assets/competitions/hackathon.png",
      "colors": [Colors.purpleAccent, Colors.deepPurple],
    },
    {
      "title": "Dance Night",
      "img": "assets/competitions/dance.png",
      "colors": [Colors.tealAccent, Colors.teal],
    },
  ];

  void toggleActions() {
    setState(() {
      showActions = !showActions;
    });
  }

  void navigateToApplications() {
    setState(() => showActions = false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            MyApplicationsPage(competitions: registeredCompetitions),
      ),
    );
  }

  void navigateToCertificates() {
    setState(() => showActions = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CertificatesPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
              backgroundImage: AssetImage(widget.profileImage),
            ),
            const SizedBox(height: 15),
            const Text(
              "John Doe",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const Text(
              "john@example.com",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),
            // Dummy Logout button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logout pressed (dummy)")),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (showActions) ...[
            FloatingActionButton.extended(
              heroTag: "certificates",
              backgroundColor: Colors.pinkAccent,
              label: const Text("Certificates"),
              icon: const Icon(Icons.emoji_events),
              onPressed: navigateToCertificates,
            ),
            const SizedBox(height: 10),
            FloatingActionButton.extended(
              heroTag: "applications",
              backgroundColor: Colors.deepPurpleAccent,
              label: const Text("My Applications"),
              icon: const Icon(Icons.description),
              onPressed: navigateToApplications,
            ),
            const SizedBox(height: 10),
          ],
          FloatingActionButton(
            heroTag: "main",
            backgroundColor: Colors.teal,
            child: Icon(showActions ? Icons.close : Icons.menu),
            onPressed: toggleActions,
          ),
        ],
      ),
    );
  }
}

/// My Applications Page
class MyApplicationsPage extends StatelessWidget {
  final List<Map<String, dynamic>> competitions;

  const MyApplicationsPage({super.key, required this.competitions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Applications"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: competitions.length,
          itemBuilder: (context, index) {
            final comp = competitions[index];
            final title = comp["title"] as String;
            final colors = comp["colors"] as List<Color>;
            final image = comp["img"] as String;

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 6,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(Icons.emoji_events, color: Colors.white),
                  title: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.white,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CertificateDetailPage(
                          title: title,
                          imageAsset: image,
                          gradientColors: colors,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Certificates Page
class CertificatesPage extends StatelessWidget {
  const CertificatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final certificates = [
      {
        "title": "Dance",
        "img": "assets/certificates/dance.png",
        "colors": [Colors.purpleAccent, Colors.deepPurple],
      },
      {
        "title": "Singing",
        "img": "assets/certificates/singing.png",
        "colors": [Colors.orangeAccent, Colors.deepOrange],
      },
      {
        "title": "Captcha",
        "img": "assets/certificates/captcha.png",
        "colors": [Colors.tealAccent, Colors.teal],
      },
      {
        "title": "Speech",
        "img": "assets/certificates/speech.png",
        "colors": [Colors.orangeAccent, Colors.deepOrange],
      },
      {
        "title": "Cooking",
        "img": "assets/certificates/cook.png",
        "colors": [Colors.tealAccent, Colors.teal],
      },
      {
        "title": "Rangoli",
        "img": "assets/certificates/rangoli.png",
        "colors": [Colors.tealAccent, Colors.teal],
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Certificates")),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: certificates.length,
          itemBuilder: (context, index) {
            final cert = certificates[index];
            final title = cert["title"] as String;
            final colors = cert["colors"] as List<Color>;
            final img = cert["img"] as String;

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 6,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: const Icon(Icons.file_present, color: Colors.white),
                  title: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.white,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CertificateDetailPage(
                          title: title,
                          imageAsset: img,
                          gradientColors: colors,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Certificate Detail Page
class CertificateDetailPage extends StatelessWidget {
  final String title;
  final String imageAsset;
  final List<Color> gradientColors;

  const CertificateDetailPage({
    super.key,
    required this.title,
    required this.imageAsset,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(imageAsset, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }
}
