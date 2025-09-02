import 'package:flutter/material.dart';
import 'auth/login_screen.dart';
import 'auth/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/competitions_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/clubs/razzle_screen.dart';
import 'screens/clubs/chords_screen.dart';
import 'screens/clubs/peltte_screen.dart';
import 'screens/clubs/mask_screen.dart';
import 'screens/clubs/captcha_screen.dart';
import 'screens/clubs/speaker_screen.dart';
import 'screens/clubs/literacy_screen.dart';

void main() {
  runApp(const EuphoriaApp());
}

class EuphoriaApp extends StatelessWidget {
  const EuphoriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Euphoria Club",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        cardTheme: const CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          elevation: 6,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      initialRoute: "/splash",
      routes: {
        "/splash": (context) => const SplashScreen(),
        "/login": (context) => const LoginScreen(),
        "/signup": (context) => const SignupScreen(),
        "/home": (context) => const HomeScreen(),
        "/competitions": (context) =>  CompetitionsScreen(),
        "/profile": (context) => const ProfileScreen(),
        "/razzle": (context) => const RazzleScreen(),
        "/chords": (context) => const ChordsScreen(),
        "/peltte": (context) => const PaletteScreen(),
        "/mask": (context) => const MaskScreen(),
        "/captcha": (context) => const CaptureScreen(),
        "/speaker": (context) => const SpeakerScreen(),
        "/literacy": (context) => const LiteracyScreen(),
      },
    );
  }
}
