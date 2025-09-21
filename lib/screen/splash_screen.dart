import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initApp();
  }

  /// Initialize app: request permissions, then check login flow
  Future<void> _initApp() async {
    await _requestPermissions();
    _checkLoginStatus();
  }

  /// Ask for all required permissions
  Future<void> _requestPermissions() async {
    // Request common permissions
    final Map<Permission, PermissionStatus> statuses = await [
      Permission.locationWhenInUse,
      Permission.camera,
      Permission.storage, // For Android 12 and below
      // For Android 13+ photo/media access you can also add:
      // Permission.photos,
    ].request();

    // If any permission is permanently denied, guide user to settings
    if (statuses.values.any((s) => s.isPermanentlyDenied)) {
      await openAppSettings();
    }
  }

  /// Check login/registration state and navigate accordingly
  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final bool hasMPIN = prefs.getString('mpin') != null;
    final bool isRegistered = prefs.getBool('isRegistered') ?? false;

    Timer(const Duration(seconds: 3), () {
      if (isLoggedIn && hasMPIN) {
        Navigator.pushReplacementNamed(context, '/mpin_login_screen');
      } else if (isLoggedIn && isRegistered) {
        Navigator.pushReplacementNamed(context, '/mpin_setup_screen');
      } else if (isLoggedIn) {
        Navigator.pushReplacementNamed(context, '/user_registration');
      } else {
        Navigator.pushReplacementNamed(context, '/login_screen');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF9933),
              Color(0xFFFFFFFF),
              Color(0xFF138808),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Icon(
                  Icons.flag,
                  color: Colors.white,
                  size: 60,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'BJP Government',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Official Application',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
