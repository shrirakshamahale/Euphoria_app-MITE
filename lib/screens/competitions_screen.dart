import 'package:flutter/material.dart';

class CompetitionsScreen extends StatelessWidget {
  const CompetitionsScreen({super.key});

  final List<Map<String, String>> comps = const [
    {
      "title": "Hackathon Winners",
      "img": "assets/competitions/hackathon.png",
      "desc":
          "Build amazing apps in 48 hours!\nCollaborate with other developers and designers.\nSolve real-world problems creatively.\nShowcase your project to mentors and win exciting prizes.",
      "startDate": "2025-09-10",
      "endDate": "2025-09-12",
      "rounds": "Online Registration, Preliminary Submission, Final Hackathon",
      "cashPrize": "₹50,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Dance Night",
      "img": "assets/competitions/dance.png",
      "desc":
          "Showcase your moves and win prizes!\nExpress yourself through various dance styles.\nCompete with talented dancers from all over.\nEnjoy an electrifying night of rhythm and fun.",
      "startDate": "2025-09-15",
      "endDate": "2025-09-17",
      "rounds": "Audition, Semi-Final, Grand Finale",
      "cashPrize": "₹20,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Coding Marathon",
      "img": "assets/competitions/coding.png",
      "desc":
          "Test your coding skills in a 24-hour challenge.\nSolve complex problems under time pressure.\nCollaborate with team members effectively.\nGet recognized for innovative solutions and speed.",
      "startDate": "2025-09-20",
      "endDate": "2025-09-21",
      "rounds": "Online Coding Test, Hackathon Finals",
      "cashPrize": "₹30,000",
      "certificate": "Participation certificate for all participants",
    },
    {
      "title": "Art Fest",
      "img": "assets/competitions/dance.png",
      "desc":
          "Unleash your creativity and paint your masterpiece.\nExperiment with colors, textures, and ideas.\nShowcase your art to a wider audience.\nWin awards and inspire others with your talent.",
      "startDate": "2025-09-22",
      "endDate": "2025-09-24",
      "rounds": "Submission, Exhibition, Winner Announcement",
      "cashPrize": "₹15,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Quiz Challenge",
      "img": "assets/competitions/marathon.png",
      "desc":
          "Answer tricky questions and prove your knowledge.\nTest your memory and reasoning skills.\nCompete with curious minds from everywhere.\nEarn recognition and exciting prizes for victory.",
      "startDate": "2025-09-25",
      "endDate": "2025-09-26",
      "rounds": "Preliminary, Semi-Final, Grand Final",
      "cashPrize": "₹10,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Music Battle",
      "img": "assets/competitions/poetry.png",
      "desc":
          "Compete with the best and hit the right notes.\nPerform solos or group pieces with flair.\nShowcase your musical talent to judges.\nWin applause, awards, and unforgettable memories.",
      "startDate": "2025-09-28",
      "endDate": "2025-09-29",
      "rounds": "Audition, Semi-Final, Grand Finale",
      "cashPrize": "₹25,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Robotics Showdown",
      "img": "assets/competitions/robo.png",
      "desc":
          "Build, code, and control robots to win big.\nTest your engineering and programming skills.\nCompete against innovative robotic designs.\nEarn prizes and recognition for creative solutions.",
      "startDate": "2025-10-01",
      "endDate": "2025-10-03",
      "rounds": "Design, Build, Competition Finals",
      "cashPrize": "₹40,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Photography Contest",
      "img": "assets/competitions/photo.png",
      "desc":
          "Capture moments and win accolades.\nExperiment with angles, lighting, and themes.\nShow your perspective through stunning photos.\nGet recognized and inspire others with your shots.",
      "startDate": "2025-10-05",
      "endDate": "2025-10-07",
      "rounds": "Submission, Jury Review, Winner Announcement",
      "cashPrize": "₹12,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Debate Championship",
      "img": "assets/competitions/debate.png",
      "desc":
          "Argue, persuade, and dominate the stage.\nPresent strong points with clarity and confidence.\nChallenge opponents with critical thinking.\nWin the debate and earn accolades for eloquence.",
      "startDate": "2025-10-10",
      "endDate": "2025-10-12",
      "rounds": "Preliminary, Semi-Final, Grand Final",
      "cashPrize": "₹18,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Cooking Challenge",
      "img": "assets/competitions/cook.png",
      "desc":
          "Cook your way to victory with delicious creations.\nExperiment with flavors, textures, and presentation.\nImpress judges with unique recipes and skills.\nWin prizes and become the culinary star of the event.",
      "startDate": "2025-10-15",
      "endDate": "2025-10-16",
      "rounds": "Registration, Cooking, Judging",
      "cashPrize": "₹20,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Short Film Fest",
      "img": "assets/competitions/short.png",
      "desc":
          "Tell compelling stories in under 10 minutes.\nShowcase your creativity in film direction.\nEngage the audience with powerful storytelling.\nWin awards for the most impactful films.",
      "startDate": "2025-10-18",
      "endDate": "2025-10-20",
      "rounds": "Submission, Screening, Award Ceremony",
      "cashPrize": "₹15,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Startup Pitch",
      "img": "assets/competitions/ascend.png",
      "desc":
          "Pitch your brilliant business idea confidently.\nConvince investors with a solid plan.\nShowcase innovation and entrepreneurial skills.\nGet funding and mentorship for your startup dreams.",
      "startDate": "2025-10-22",
      "endDate": "2025-10-23",
      "rounds": "Pitch Deck, Presentation, Jury Review",
      "cashPrize": "₹50,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Gaming Tournament",
      "img": "assets/competitions/epic.png",
      "desc":
          "Show your skills and dominate the leaderboard.\nCompete in popular multiplayer games.\nStrategize, coordinate, and outplay your rivals.\nWin prizes, glory, and recognition in gaming.",
      "startDate": "2025-10-25",
      "endDate": "2025-10-26",
      "rounds": "Qualifiers, Semi-Finals, Finals",
      "cashPrize": "₹30,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Poetry Slam",
      "img": "assets/competitions/poetry.png",
      "desc":
          "Express your soul in words and captivate the audience.\nPerform original poems with emotion and flair.\nCompete against passionate poets from everywhere.\nWin applause, recognition, and special awards.",
      "startDate": "2025-10-28",
      "endDate": "2025-10-29",
      "rounds": "Preliminary, Semi-Final, Grand Finale",
      "cashPrize": "₹8,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
    {
      "title": "Science Expo",
      "img": "assets/competitions/scie.png",
      "desc":
          "Showcase innovative experiments and research.\nPresent scientific ideas in an engaging way.\nCompete with bright minds from all fields.\nWin prizes and inspire curiosity in others.",
      "startDate": "2025-11-01",
      "endDate": "2025-11-03",
      "rounds": "Submission, Demonstration, Awards",
      "cashPrize": "₹12,000",
      "certificate":
          "Participation certificate for all, winner certificate for top 3",
    },
  ];

  void _showRegisterDialog(BuildContext context, String compTitle) {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final usnCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.event_available, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Expanded(child: Text("Register for $compTitle")),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.person, color: Colors.deepPurple),
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email, color: Colors.deepPurple),
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: usnCtrl,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.badge, color: Colors.deepPurple),
                labelText: "USN",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              print("Name: ${nameCtrl.text}");
              print("Email: ${emailCtrl.text}");
              print("USN: ${usnCtrl.text}");
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("🎉 Registered successfully!")),
              );
            },
            icon: const Icon(Icons.check_circle),
            label: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  void _openCompetitionDetail(BuildContext context, Map<String, String> comp) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CompetitionDetailPage(
          title: comp["title"]!,
          imageAsset: comp["img"]!,
          description: comp["desc"]!,
          startDate: comp["startDate"]!,
          endDate: comp["endDate"]!,
          rounds: comp["rounds"]!,
          cashPrize: comp["cashPrize"]!,
          certificate: comp["certificate"]!,
          onRegister: () => _showRegisterDialog(context, comp["title"]!),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<List<Color>> gradientColors = [
      [Colors.purpleAccent, Colors.indigo],
      [Colors.orange, Colors.deepOrangeAccent],
      [Colors.teal, Colors.cyan],
      [Colors.pink, Colors.redAccent],
      [Colors.lightBlue, Colors.blueAccent],
      [Colors.green, Colors.lightGreenAccent],
      [Colors.yellow, Colors.amberAccent],
      [Colors.deepOrange, Colors.orangeAccent],
      [Colors.cyanAccent, Colors.blue],
      [Colors.lime, Colors.greenAccent],
      [Colors.indigoAccent, Colors.purple],
      [Colors.red, Colors.pinkAccent],
      [Colors.blue, Colors.lightBlueAccent],
      [Colors.tealAccent, Colors.green],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("Competitions")),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: comps.length,
          itemBuilder: (ctx, i) {
            final c = comps[i];
            final colors = gradientColors[i % gradientColors.length];
            return GestureDetector(
              onTap: () => _openCompetitionDetail(context, c),
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 5,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.asset(c["img"]!, fit: BoxFit.cover),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          c["title"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CompetitionDetailPage extends StatelessWidget {
  final String title;
  final String imageAsset;
  final String description;
  final String startDate;
  final String endDate;
  final String rounds;
  final String cashPrize;
  final String certificate;
  final VoidCallback onRegister;

  const CompetitionDetailPage({
    super.key,
    required this.title,
    required this.imageAsset,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.rounds,
    required this.cashPrize,
    required this.certificate,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
               borderRadius: BorderRadius.circular(16),
             child: Image.asset(
               imageAsset,
                fit: BoxFit.cover,
                 width: double.infinity, // makes it stretch full width
                height: 380,            // adjust height as you like
              ),
                 ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                description,
                style: const TextStyle(fontSize: 18, color: Colors.white70),
              ),
              const SizedBox(height: 20),

              // Start and End Date Cards
              Row(
                children: [
                  Expanded(
                    child: Card(
                      color: Colors.deepPurpleAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            const Icon(Icons.calendar_today,
                                color: Colors.white),
                            const SizedBox(height: 6),
                            const Text("Start Date",
                                style: TextStyle(color: Colors.white70)),
                            Text(startDate,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      color: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            const Icon(Icons.flag, color: Colors.white),
                            const SizedBox(height: 6),
                            const Text("End Date",
                                style: TextStyle(color: Colors.white70)),
                            Text(endDate,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              Text("Rounds: $rounds",
                  style: const TextStyle(color: Colors.white70)),
              Text("Cash Prize: $cashPrize",
                  style: const TextStyle(
                      color: Colors.yellowAccent,
                      fontWeight: FontWeight.bold)),

              const SizedBox(height: 12),

              // Certificate Section
              Card(
                color: Colors.orangeAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.emoji_events, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "Certificate: $certificate",
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Vibrant Register Button
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 60, vertical: 18),
                    backgroundColor: Colors.yellow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 6,
                  ),
                  onPressed: onRegister,
                  icon: const Icon(Icons.app_registration, color: Colors.pink),
                  label: const Text("Register Now",
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
