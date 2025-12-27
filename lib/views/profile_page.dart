import 'package:flutter/material.dart';
import 'package:ma_grossesse/theme/app_colors.dart';
import 'package:ma_grossesse/views/change_password_page.dart';
import 'package:ma_grossesse/views/modify_profile.dart';

class ProfilePage extends StatefulWidget {
  final Map<String, dynamic> userData;

  const ProfilePage({super.key, required this.userData});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late String name;
  late String email;
  late int age;
  late double weight;
  late double height;
  late String? imagePath;

  @override
  void initState() {
    super.initState();
    name = widget.userData['name'] ?? '';
    email = widget.userData['email'] ?? '';
    age = widget.userData['age'] ?? 0;
    weight = widget.userData['weight']?.toDouble() ?? 0.0;
    height = widget.userData['height']?.toDouble() ?? 0.0;
    imagePath = widget.userData['imagePath'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed:
              () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/home',
                (route) => false,
              ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildProfilePicture(),
            const SizedBox(height: 30),
            _buildInfo("Nom complet", name),
            _buildInfo("Email", email),
            _buildInfo("Âge", "$age ans"),
            _buildInfo("Poids actuel", "${weight.toStringAsFixed(1)} kg"),
            _buildInfo("Taille", "${height.toStringAsFixed(1)} cm"),
            const SizedBox(height: 30),
            _buildEditButton(context),
            const SizedBox(height: 15),
            _buildChangePasswordButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Center(
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey[200],
          border: Border.all(color: AppColors.primaryColor, width: 2),
          image: DecorationImage(
            image:
                imagePath != null && imagePath!.isNotEmpty
                    ? AssetImage(imagePath!) // Use AssetImage for local assets
                    : const AssetImage('assets/images/default_profile.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _navigateToModifyProfile(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          "Modifier les informations",
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildChangePasswordButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => _navigateToChangePassword(context),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          side: BorderSide(color: AppColors.primaryColor),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          "Modifier le mot de passe",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  Future<void> _navigateToModifyProfile(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => ModifyProfilePage(
              currentName: name,
              currentEmail: email,
              currentAge: age.toString(),
              currentWeight: weight.toString(),
              currentHeight: height,
              currentImage: imagePath ?? '',
            ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        name = result['name'] ?? name;
        email = result['email'] ?? email;
        age = int.tryParse(result['age'] ?? '') ?? age;
        weight = double.tryParse(result['weight'] ?? '') ?? weight;
        height = double.tryParse(result['height'] ?? '') ?? height;
        imagePath = result['imagePath'] ?? imagePath;
      });
    }
  }

  Future<void> _navigateToChangePassword(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChangePasswordPage()),
    );
  }
}
