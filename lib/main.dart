import 'package:flutter/material.dart';
import 'package:ma_grossesse/views/home.dart';
import 'package:ma_grossesse/views/welcome_page.dart';
import 'package:ma_grossesse/views/signin.dart';
import 'package:ma_grossesse/views/signup.dart';
import 'package:ma_grossesse/theme/app_colors.dart';
import 'package:ma_grossesse/views/profile_page.dart';
import 'package:ma_grossesse/views/forgot_password.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MaGrossesse',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white, // texte et icônes
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => WelcomePage(), // ← page d'accueil
        '/home': (context) => HomePage(), // ← page principale
        '/signin': (context) => LoginPage(), // ← optionnel si tu veux
        '/signup':
            (context) => SignupPage(
              onSignupSuccess: (Map<String, dynamic> userData) {
                Navigator.pushNamed(context, '/home');
              },
            ), // ← optionnel si tu veux
        '/profile': (context) => ProfilePage(userData: <String, dynamic>{}),
        '/forgot_password':
            (context) => ForgotPasswordPage(
              onPasswordReset: (String email) async {
                // Action à effectuer après la réinitialisation du mot de passe
                Navigator.pushNamed(context, '/signin');
                return;
              },
            ),
      },
    );
  }
}
