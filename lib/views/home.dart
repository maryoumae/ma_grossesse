import 'package:flutter/material.dart';
import 'package:ma_grossesse/theme/app_colors.dart';
import 'calendar_page.dart';
import 'exercise_page.dart';
import 'nutrition_page.dart';
import 'appointment_page.dart';
import 'profile_page.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final Map<String, dynamic> currentUser = {
    'id': 1,
    'name': 'Marie Dupont',
    'email': "marie@example.com",
    'pregnancyWeek': 13,
    'lastPeriodDate': DateTime.now().subtract(const Duration(days: 56)),
    'weight': 62.5,
    'height': 165.0,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getCurrentPage(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _getCurrentPage() {
    final currentWeek = _calculatePregnancyWeek();

    if (_selectedIndex == 1) {
      return ProfilePage(userData: currentUser);
    }

    return Scaffold(
      appBar: _buildHomeAppBar(),
      body: HomeContent(
        currentWeek: currentWeek,
        onCalendarPressed:
            () => _navigateTo(PregnancyCalendarPage(currentWeek: currentWeek)),
      ),
    );
  }

  int _calculatePregnancyWeek() {
    final now = DateTime.now();
    final difference = now.difference(currentUser['lastPeriodDate']);
    return (difference.inDays / 7).floor();
  }

  AppBar _buildHomeAppBar() {
    return AppBar(
      title: Image.asset('img/logolight.png', height: 25, fit: BoxFit.contain),
      centerTitle: true,
      backgroundColor: AppColors.primaryColor,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.white, size: 30),
        onPressed: () => _showMenu(context),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings, color: Colors.white, size: 30),
          onPressed:
              () => _navigateTo(
                SettingsPage(
                  userData: currentUser,
                  onNotificationToggle: (bool value) {
                    // Handle notification toggle here
                  },
                  onLogout: () {
                    // Handle logout here
                  },
                ),
              ),
        ),
      ],
    );
  }

  void _navigateTo(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  void _showMenu(BuildContext context) {
    final currentWeek = _calculatePregnancyWeek();

    showModalBottomSheet(
      context: context,
      builder:
          (context) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildMenuTile(
                  context,
                  icon: Icons.local_dining,
                  imagePath: 'img/nutrition.png',
                  title: 'Alimentation',
                  onTap:
                      () =>
                          _navigateTo(NutritionPage(currentWeek: currentWeek)),
                ),
                const Divider(),
                _buildMenuTile(
                  context,
                  icon: Icons.fitness_center,
                  imagePath: 'img/fitness.png',
                  title: 'Exercices',
                  onTap:
                      () => _navigateTo(ExercisePage(currentWeek: currentWeek)),
                ),
                const Divider(),
                _buildMenuTile(
                  context,
                  icon: Icons.calendar_today,
                  imagePath: 'img/appointment.png',
                  title: 'Rendez-vous',
                  onTap: () => _navigateTo(AppointmentPage()),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildMenuIcon(IconData icon, String imagePath) {
    try {
      return Image.asset(
        imagePath,
        width: 24,
        height: 24,
        errorBuilder:
            (context, error, stackTrace) =>
                Icon(icon, color: AppColors.primaryColor),
      );
    } catch (e) {
      return Icon(icon, color: AppColors.primaryColor);
    }
  }

  Widget _buildMenuTile(
    BuildContext context, {
    required IconData icon,
    required String imagePath,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: _buildMenuIcon(icon, imagePath),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        setState(() => _selectedIndex = index);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
      ],
    );
  }
}

class HomeContent extends StatelessWidget {
  final int currentWeek;
  final VoidCallback onCalendarPressed;

  const HomeContent({
    super.key,
    required this.currentWeek,
    required this.onCalendarPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pregnancy week card
          GestureDetector(
            onTap: onCalendarPressed,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink[100]!, Colors.pink[50]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Semaine $currentWeek",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Développement de votre bébé",
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.primaryColor,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Progress bar
          LinearProgressIndicator(
            value: currentWeek / 40,
            backgroundColor: Colors.grey[200],
            color: AppColors.primaryColor,
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Semaine 1", style: TextStyle(color: Colors.grey[600])),
                Text("Semaine 40", style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Weekly advice
          const Text(
            "Conseils de la semaine",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor, width: 2.0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getWeeklyAdvice(currentWeek),
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 8),
                const Text(
                  "N'oubliez pas de boire au moins 2L d'eau par jour.",
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Next appointment
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Prochain rendez-vous",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text("Échographie morphologique"),
                      const Text("Date: 15/06/2023 à 14:30"),
                      const Text("Lieu: Cabinet du Dr. Martin"),
                    ],
                  ),
                ),
                Image.asset('img/rendez-vous.png', width: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getWeeklyAdvice(int week) {
    if (week <= 12) {
      return "Durant le premier trimestre, privilégiez les aliments riches en acide folique comme les légumes verts à feuilles. Reposez-vous autant que possible et évitez le stress.";
    } else if (week <= 28) {
      return "Au deuxième trimestre, vous devriez avoir plus d'énergie. C'est le moment idéal pour des exercices doux comme la marche ou le yoga prénatal.";
    } else {
      return "En fin de grossesse, préparez votre valise pour la maternité. Écoutez votre corps et reposez-vous fréquemment. Les contractions de Braxton-Hicks sont normales.";
    }
  }
}
