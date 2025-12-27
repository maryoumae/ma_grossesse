import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ma_grossesse/theme/app_colors.dart';

class SignupPage extends StatefulWidget {
  final Function(Map<String, dynamic>) onSignupSuccess;

  const SignupPage({super.key, required this.onSignupSuccess});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _lastPeriodController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _lastPeriodController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Image.asset('img/pregnant.png', width: 90, height: 90),
                  const SizedBox(height: 30),
                  Text(
                    'Inscription',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink[900],
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildSignupForm(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        Container(color: Colors.white),
        ..._buildDecorativeCircles(size),
      ],
    );
  }

  List<Widget> _buildDecorativeCircles(Size size) {
    return [
      Positioned(
        top: 50,
        left: 20,
        child: _buildCircle(80, Colors.pink[100]!.withOpacity(0.5)),
      ),
      Positioned(
        bottom: 100,
        right: 30,
        child: _buildCircle(120, Colors.pink[100]!.withOpacity(0.3)),
      ),
      Positioned(
        top: size.height * 0.3,
        left: size.width * 0.5,
        child: Transform.rotate(
          angle: 0.5,
          child: _buildCircle(60, Colors.pink[200]!.withOpacity(0.4)),
        ),
      ),
      Positioned(
        bottom: -size.width * 0.2,
        left: -size.width * 0.2,
        child: _buildCircle(
          size.width * 0.6,
          Colors.pink[100]!.withOpacity(0.4),
        ),
      ),
      Positioned(
        top: -size.width * 0.15,
        right: -size.width * 0.15,
        child: _buildCircle(
          size.width * 0.5,
          const Color.fromARGB(255, 250, 151, 185).withOpacity(0.3),
        ),
      ),
    ];
  }

  Widget _buildCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildSignupForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          _buildFormField(
            controller: _nameController,
            label: 'Nom complet',
            icon: Icons.person,
            validator:
                (value) =>
                    value?.isEmpty ?? true
                        ? 'Veuillez entrer votre nom complet'
                        : null,
          ),
          const SizedBox(height: 16),
          _buildFormField(
            controller: _emailController,
            label: 'Email',
            icon: Icons.email,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value?.isEmpty ?? true) return 'Veuillez entrer votre email';
              if (!value!.contains('@')) return 'Email invalide';
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildFormField(
            controller: _passwordController,
            label: 'Mot de passe',
            icon: Icons.lock,
            obscureText: true,
            validator: (value) {
              if (value?.isEmpty ?? true)
                return 'Veuillez entrer un mot de passe';
              if (value!.length < 6)
                return 'Le mot de passe doit contenir au moins 6 caractères';
              return null;
            },
          ),
          const SizedBox(height: 16),
          _buildFormField(
            controller: _confirmPasswordController,
            label: 'Confirmer le mot de passe',
            icon: Icons.lock,
            obscureText: true,
            validator:
                (value) =>
                    value != _passwordController.text
                        ? 'Les mots de passe ne correspondent pas'
                        : null,
          ),
          const SizedBox(height: 16),
          _buildDateField(),
          const SizedBox(height: 30),
          _buildSubmitButton(),
          const SizedBox(height: 20),
          _buildLoginLink(),
        ],
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: _customDecoration(label, icon),
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
    );
  }

  Widget _buildDateField() {
    return TextFormField(
      controller: _lastPeriodController,
      decoration: _customDecoration(
        'Date dernières règles',
        Icons.calendar_today,
      ),
      readOnly: true,
      onTap: () => _selectLastPeriodDate(context),
      validator:
          (value) =>
              value?.isEmpty ?? true
                  ? 'Veuillez entrer la date de vos dernières règles'
                  : null,
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child:
            _isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                  "S'inscrire",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Déjà un compte ?", style: TextStyle(color: Colors.black)),
        TextButton(
          onPressed: () => Navigator.pushNamed(context, "/signin"),
          child: Text(
            "Se connecter",
            style: TextStyle(color: AppColors.primaryColor),
          ),
        ),
      ],
    );
  }

  InputDecoration _customDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.bold,
      ),
      border: const OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
      ),
      prefixIcon: Icon(icon, color: AppColors.primaryColor),
    );
  }

  Future<void> _selectLastPeriodDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 280)),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _lastPeriodController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final pregnancyWeek =
          DateTime.now()
              .difference(
                DateFormat('dd/MM/yyyy').parse(_lastPeriodController.text),
              )
              .inDays ~/
          7;

      final userData = {
        'name': _nameController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
        'lastPeriodDate': _lastPeriodController.text,
        'pregnancyWeek': pregnancyWeek,
        'age': 0, // Default value
        'weight': 60.0, // Default value
        'height': 160.0, // Default value
      };

      widget.onSignupSuccess(userData);

      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Erreur: ${e.toString()}')));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
