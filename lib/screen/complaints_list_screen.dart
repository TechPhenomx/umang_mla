import 'package:flutter/material.dart';

class ComplaintsListScreen extends StatelessWidget {
  const ComplaintsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Complaints'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ComplaintListItem(
            title: 'Road Pothole near Main Market',
            status: 'Resolved',
            date: '2023-11-10',
            statusColor: Colors.green,
          ),
          ComplaintListItem(
            title: 'Water Supply Issue in Sector 5',
            status: 'In Progress',
            date: '2023-11-15',
            statusColor: Colors.orange,
          ),
          ComplaintListItem(
            title: 'Street Light Not Working',
            status: 'Pending',
            date: '2023-11-20',
            statusColor: Colors.red,
          ),
          ComplaintListItem(
            title: 'Garbage Collection Problem',
            status: 'Resolved',
            date: '2023-11-05',
            statusColor: Colors.green,
          ),
          ComplaintListItem(
            title: 'Drainage Blockage in Lane 3',
            status: 'In Progress',
            date: '2023-11-18',
            statusColor: Colors.orange,
          ),
        ],
      ),
    );
  }
}

class ComplaintListItem extends StatelessWidget {
  final String title;
  final String status;
  final String date;
  final Color statusColor;

  const ComplaintListItem({
    super.key,
    required this.title,
    required this.status,
    required this.date,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 8,
          decoration: BoxDecoration(
            color: statusColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text('Status: $status', style: TextStyle(color: statusColor)),
            const SizedBox(height: 4),
            Text('Submitted on: $date'),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Navigate to complaint details
        },
      ),
    );
  }
}