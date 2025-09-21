import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screen/achievements_screen.dart';
import 'screen/appointment_screen.dart';
import 'screen/budget_tracker_screen.dart';
import 'screen/complaint_screen.dart';
import 'screen/complaints_list_screen.dart';
import 'screen/events_screen.dart';
import 'screen/home_screen.dart';
import 'screen/login_screen.dart';
import 'screen/map_screen.dart';
import 'screen/mpin_login_screen.dart';
import 'screen/mpin_setup_screen.dart';
import 'screen/news_screen.dart';
import 'screen/notifications_screen.dart';
import 'screen/polls_screen.dart';
import 'screen/profile_screen.dart';
import 'screen/splash_screen.dart';
import 'screen/user_registration_screen.dart';
import 'screen/verification_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Umang MLA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF9933),
          primary: const Color(0xFFFF9933),
          secondary: const Color(0xFF138808),
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF9933),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF9933),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFFF9933)),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      initialRoute: '/splash_screen',
      routes: {
        '/splash_screen': (context) => const SplashScreen(),
        '/login_screen': (context) => const LoginScreen(),
        '/user_registration': (context) => const UserRegistrationScreen(),
        '/mpin_setup_screen': (context) => const MPINSetupScreen(),
        '/mpin_login_screen': (context) => const MPINLoginScreen(),
        '/home_screen': (context) => const HomeScreen(),
        '/complaint_screen': (context) => const ComplaintScreen(),
        '/complaints_list_screen': (context) => const ComplaintsListScreen(),
        '/news_screen': (context) => const NewsScreen(),
        '/notifications_screen': (context) => const NotificationsScreen(),
        '/profile_screen': (context) => const ProfileScreen(),
        '/events_screen': (context) => const EventsScreen(),
        '/polls_screen': (context) => const PollsScreen(),
        '/map_screen': (context) => const MapScreen(),
        '/achievements_screen': (context) => const AchievementsScreen(),
        '/verification_screen': (context) => const VerificationScreen(),
        '/budget_tracker_screen': (context) => BudgetTrackerScreen(),
        '/appointment_screen': (context) => AppointmentScreen(),
      },
    );
  }
}