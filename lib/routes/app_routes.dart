import 'package:flutter/material.dart';
import '../views/signin.dart';
import '../views/signup.dart';
import '../views/home.dart';
import '../views/calendar_page.dart';
import '../views/appointment_page.dart';
import '../views/exercise_page.dart';
import '../views/nutrition_page.dart';
import '../views/settings_page.dart';
import '../views/profile_page.dart';
import '../views/welcome_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> staticRoutes = {
    '/': (context) => WelcomePage(),
    '/login': (context) => LoginPage(),
    '/signup':
        (context) =>
            SignupPage(onSignupSuccess: (Map<String, dynamic> userData) {}),
    '/home': (context) => HomePage(),
    '/calendar':
        (context) =>
            PregnancyCalendarPage(currentWeek: DateTime.now().weekOfYear),
    '/appointments': (context) => AppointmentPage(),
    '/exercises':
        (context) => ExercisePage(currentWeek: DateTime.now().weekOfYear),
    '/nutrition': (context) => NutritionPage(currentWeek: 0),
    '/settings':
        (context) => SettingsPage(
          userData: const <String, dynamic>{},
          onNotificationToggle: (bool value) {},
          onLogout: () {},
        ),
    '/profile': (context) => ProfilePage(userData: const <String, dynamic>{}),
  };
}

extension on DateTime {
  get weekOfYear => null;
}
