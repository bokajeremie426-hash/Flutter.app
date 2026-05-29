import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_first_app/theme/app_theme.dart';
import 'package:my_first_app/screens/splash_screen.dart';
import 'package:my_first_app/screens/onboarding_screen.dart';
import 'package:my_first_app/screens/home_screen.dart';
import 'package:my_first_app/screens/language_screen.dart';
import 'package:my_first_app/screens/lesson_screen.dart';
import 'package:my_first_app/screens/quiz_screen.dart';
import 'package:my_first_app/screens/messages_screen.dart';
import 'package:my_first_app/screens/games_screen.dart';
import 'package:my_first_app/screens/stories_screen.dart';
import 'package:my_first_app/screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Status bar transparente, icônes claires (adaptées au fond sombre)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0D0800),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Verrouiller l'orientation en portrait
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) => runApp(const NzassaApp()));
}

class NzassaApp extends StatelessWidget {
  const NzassaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'N\'ZASSA 68',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/':            (context) => const SplashScreen(),
        '/onboarding':  (context) => const OnboardingScreen(),
        '/home':        (context) => const HomeScreen(),
        '/language':    (context) => const LanguageScreen(),
        '/lesson':      (context) => const LessonScreen(),
        '/quiz':        (context) => const QuizScreen(),
        '/messages':    (context) => const MessagesScreen(),
        '/games':       (context) => const GamesScreen(),
        '/stories':     (context) => const StoriesScreen(),
        '/profile':     (context) => const ProfileScreen(),
      },
    );
  }
}
