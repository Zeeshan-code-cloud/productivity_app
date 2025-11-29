import 'package:flutter/material.dart';
import 'package:untitled/screens/add_app_screen.dart';
import 'package:untitled/screens/bottom_nav_bar.dart';
import 'package:untitled/screens/focus_mode.dart';
import 'package:untitled/screens/home_screen.dart';
import 'package:untitled/screens/onboarding_screen.dart';
import 'package:untitled/screens/settings_screen.dart';
import 'package:untitled/screens/splash_screen.dart';
import 'package:untitled/screens/statistics_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      initialRoute: "/",
      routes: {
        "/": (context) => SplashScreen(),
        "/boarding_screen": (context) => OnboardingScreen(),
        "/home": (context) => HomeScreen(),
        "/StatisticsScreen": (context) => StatisticsScreen(),
        "/settingscreen": (context) => SettingsScreen(),
        "/bottomnavbar": (context) => bottom_nav_bar(),
        "/focus_mode_screen": (context) => FocusModeScreen(),
        "/add_app_screen": (context) => AddAppScreen(),
      },
    );
  }
}
