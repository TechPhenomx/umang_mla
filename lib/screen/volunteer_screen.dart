import 'package:flutter/material.dart';

class VolunteerScreen extends StatelessWidget {
  const VolunteerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Volunteer Opportunities'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Join community initiatives and make a difference',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildVolunteerCard(
            'Cleanliness Drive',
            'Join us for a community cleaning event',
            Icons.clean_hands,
            Colors.green,
            'Nov 25, 2023',
            'Community Park',
          ),
          _buildVolunteerCard(
            'Tree Plantation',
            'Help plant trees in your area',
            Icons.nature,
            Colors.green,
            'Dec 2, 2023',
            'Sector 7 Ground',
          ),
          _buildVolunteerCard(
            'Blood Donation Camp',
            'Donate blood, save lives',
            Icons.bloodtype,
            Colors.red,
            'Nov 30, 2023',
            'Community Center',
          ),
          _buildVolunteerCard(
            'Education for All',
            'Teach underprivileged children',
            Icons.school,
            Colors.blue,
            'Every Sunday',
            'Local School',
          ),
        ],
      ),
    );
  }

  Widget _buildVolunteerCard(String title, String description, IconData icon,
      Color color, String date, String location) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 4),
                Text(date),
                const SizedBox(width: 16),
                const Icon(Icons.location_on, size: 16),
                const SizedBox(width: 4),
                Text(location),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // Show details
                    },
                    child: const Text('View Details'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Register as volunteer
                    },
                    child: const Text('Join Now'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}