import 'package:flutter/material.dart';

class EmergencyAlertScreen extends StatelessWidget {
  const EmergencyAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Alert'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Use this only for real emergencies:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildEmergencyOption(
              context,
              Icons.local_hospital,
              'Medical Emergency',
              'Ambulance required',
            ),
            _buildEmergencyOption(
              context,
              Icons.fire_extinguisher,
              'Fire Emergency',
              'Fire brigade required',
            ),
            _buildEmergencyOption(
              context,
              Icons.security,
              'Police Assistance',
              'Police help required',
            ),
            _buildEmergencyOption(
              context,
              Icons.water_damage,
              'Natural Disaster',
              'Flood, earthquake, etc.',
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Send emergency alert
                  _showConfirmationDialog(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: const Icon(Icons.warning),
                label: const Text('SEND EMERGENCY ALERT'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyOption(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.red),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Handle specific emergency type
        },
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Emergency Alert'),
        content: const Text('Are you sure you want to send an emergency alert? This should only be used for real emergencies.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Send alert
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Emergency alert sent to authorities')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('SEND ALERT'),
          ),
        ],
      ),
    );
  }
}