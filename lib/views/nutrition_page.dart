import 'package:flutter/material.dart';
import 'package:ma_grossesse/theme/app_colors.dart';

class NutritionPage extends StatelessWidget {
  final int currentWeek;

  NutritionPage({super.key, required this.currentWeek});

  final List<Map<String, dynamic>> allMeals = [
    {
      'week': 8,
      'title': 'Épinards',
      'description':
          'Riches en acide folique, essentiel pour le développement neural du fœtus.',
      'imageUrl': '',
    },
    {
      'week': 8,
      'title': 'Oranges',
      'description': 'Apport en vitamine C pour booster l\'immunité.',
      'imageUrl': '',
    },
    {
      'week': 8,
      'title': 'Lentilles',
      'description': 'Excellente source de fer végétal et de protéines.',
      'imageUrl': '',
    },
    // Add more meals for other weeks...
    {
      'week': 12,
      'title': 'Saumon',
      'description': 'Riche en oméga-3 pour le développement du cerveau.',
      'imageUrl': 'assets/nutrition/salmon.png',
    },
    {
      'week': 20,
      'title': 'Yaourt grec',
      'description':
          'Apport en calcium et protéines pour la croissance osseuse.',
      'imageUrl': 'assets/nutrition/yogurt.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final weekMeals =
        allMeals.where((meal) => meal['week'] == currentWeek).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Nutrition - Semaine $currentWeek'),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body:
          weekMeals.isEmpty
              ? _buildEmptyMessage()
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: weekMeals.length,
                itemBuilder: (context, index) {
                  return _buildMealCard(weekMeals[index]);
                },
              ),
    );
  }

  Widget _buildEmptyMessage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.no_food, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 20),
            Text(
              'Aucun aliment spécifique pour cette semaine.',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard(Map<String, dynamic> meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child:
                  meal['imageUrl']?.isNotEmpty == true
                      ? Image.asset(
                        meal['imageUrl'],
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _buildImagePlaceholder(),
                      )
                      : _buildImagePlaceholder(),
            ),
          ),
          // Text content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal['title'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  meal['description'],
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
          const SizedBox(height: 8),
          Text(
            'Image non disponible',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
