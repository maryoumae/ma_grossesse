import 'package:flutter/material.dart';
import 'package:ma_grossesse/theme/app_colors.dart';
import 'package:ma_grossesse/theme/app_fonts.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // White background with pink decorative circles
            _buildBackground(context),

            // Content
            Column(
              children: [
                // Welcome message
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    "Bienvenue sur Ma Grossesse",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink[800], // Keep pink text color
                      fontFamily: AppFonts.fontFamily,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                // Logo
                Expanded(
                  child: Center(
                    child: Image.asset(AppImages.logo, width: 250, height: 250),
                  ),
                ),

                // Button section
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              () => Navigator.pushNamed(context, "/signup"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 5,
                          ),
                          child: const Text(
                            "Continue",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Déjà un compte ?"),
                          TextButton(
                            onPressed:
                                () => Navigator.pushNamed(context, "/signin"),
                            child: Text(
                              "Se connecter",
                              style: TextStyle(color: AppColors.primaryColor),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        // White background
        Container(color: Colors.white),

        // Pink decorative circles
        Positioned(
          top: 50,
          left: 20,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.pink[100]!.withOpacity(0.5),
              shape: BoxShape.circle,
            ),
          ),
        ),

        Positioned(
          bottom: 100,
          right: 30,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.pink[100]!.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
          ),
        ),

        Positioned(
          top: MediaQuery.of(context).size.height * 0.3,
          left: MediaQuery.of(context).size.width * 0.5,
          child: Transform.rotate(
            angle: 0.5,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.pink[200]!.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        // Grand cercle en bas à gauche
        Positioned(
          bottom: -size.width * 0.2,
          left: -size.width * 0.2,
          child: Container(
            width: size.width * 0.6,
            height: size.width * 0.6,
            decoration: BoxDecoration(
              color: Colors.pink[100]!.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // Grand cercle en haut à droite
        Positioned(
          top: -size.width * 0.15,
          right: -size.width * 0.15,
          child: Container(
            width: size.width * 0.5,
            height: size.width * 0.5,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 250, 151, 185).withOpacity(0.3),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
