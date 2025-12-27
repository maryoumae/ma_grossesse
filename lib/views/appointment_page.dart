import 'package:flutter/material.dart';
import 'package:ma_grossesse/theme/app_colors.dart';
import 'package:ma_grossesse/views/add_appointment_page.dart'; // Assure you have this file and class

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  _AppointmentPageState createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  final List<Map<String, dynamic>> _appointments = [];

  // Format d'affichage inchangé
  String _formatAppointmentDetails(Map<String, dynamic> appointment) {
    final date = appointment['date'] as DateTime;
    final time = appointment['time'] as TimeOfDay;
    final formattedDate = '${date.day}/${date.month}/${date.year}';
    final formattedTime =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    return '$formattedDate à $formattedTime, ${appointment['location']}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rendez-vous médicaux'),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Prochains rendez-vous',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshAppointments,
                child: ListView.builder(
                  itemCount: _appointments.length,
                  itemBuilder: (context, index) {
                    final appointment = _appointments[index];
                    return Card(
                      color: Colors.pink[50],
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(appointment['title']),
                        subtitle: Text(_formatAppointmentDetails(appointment)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.grey[800]),
                              onPressed: () => _navigateToEdit(context, index),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red[400]),
                              onPressed: () => _confirmDelete(context, index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        onPressed: () => _navigateToAdd(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _refreshAppointments() async {
    await Future.delayed(const Duration(seconds: 1)); // Simule un chargement
  }

  Future<void> _navigateToAdd(BuildContext context) async {
    final newAppointment = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddAppointmentPage()),
    );

    if (newAppointment != null) {
      setState(() {
        _appointments.add(newAppointment);
      });
    }
  }

  Future<void> _navigateToEdit(BuildContext context, int index) async {
    final updatedAppointment = await Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) =>
                AddAppointmentPage(existingAppointment: _appointments[index]),
      ),
    );

    if (updatedAppointment != null) {
      setState(() {
        _appointments[index] = updatedAppointment;
      });
    }
  }

  Future<void> _confirmDelete(BuildContext context, int index) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Confirmer la suppression'),
            content: const Text(
              'Voulez-vous vraiment supprimer ce rendez-vous ?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Annuler'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'Supprimer',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      setState(() {
        _appointments.removeAt(index);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Rendez-vous supprimé')));
    }
  }
}
