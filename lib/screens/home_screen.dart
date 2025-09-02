import 'package:flutter/material.dart';
import '../widgets/section_card.dart';
import 'profile_screen.dart';
import 'competitions_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const ClubsList(),
      const CompetitionsScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          left: 12,
          right: 12,
          bottom: 12, // <-- space from bottom
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24), // rounded edges
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 4), // shadow effect
                ),
              ],
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              currentIndex: _index,
              selectedItemColor: Colors.yellowAccent,
              unselectedItemColor: Colors.white70,
              onTap: (i) => setState(() => _index = i),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Clubs"),
                BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "Competitions"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Clubs List
class ClubsList extends StatelessWidget {
  const ClubsList({super.key});

  @override
  Widget build(BuildContext context) {
    final clubs = [
      {"title": "Razzle", "route": "/razzle", "icon": Icons.celebration, "color1": Colors.purpleAccent, "color2": Colors.deepPurple},
      {"title": "Chords", "route": "/chords", "icon": Icons.music_note, "color1": Colors.orangeAccent, "color2": Colors.deepOrange},
      {"title": "Peltte", "route": "/peltte", "icon": Icons.color_lens, "color1": Colors.tealAccent, "color2": Colors.teal},
      {"title": "Mask", "route": "/mask", "icon": Icons.theater_comedy, "color1": Colors.pinkAccent, "color2": Colors.pink},
      {"title": "Captcha", "route": "/captcha", "icon": Icons.computer, "color1": Colors.lightBlueAccent, "color2": Colors.blue},
      {"title": "Speaker", "route": "/speaker", "icon": Icons.mic, "color1": Colors.greenAccent, "color2": Colors.green},
      {"title": "Literacy", "route": "/literacy", "icon": Icons.book, "color1": Colors.yellowAccent, "color2": Colors.amber},
    ];

    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: clubs
            .map(
              (c) => SectionCard(
                title: c["title"] as String,
                icon: c["icon"] as IconData,
                startColor: c["color1"] as Color,
                endColor: c["color2"] as Color,
                onTap: () => Navigator.pushNamed(context, c["route"] as String),
              ),
            )
            .toList(),
      ),
    );
  }
}
