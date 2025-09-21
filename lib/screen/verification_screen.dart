import 'package:flutter/material.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Verification'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Verify Your Documents',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Upload documents for verification to access government services',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: const [
                  VerificationItem(
                    title: 'Aadhaar Card Verification',
                    description: 'Verify your Aadhaar card for identity proof',
                    icon: Icons.credit_card,
                  ),
                  VerificationItem(
                    title: 'Income Certificate',
                    description: 'Upload income certificate for scheme eligibility',
                    icon: Icons.description,
                  ),
                  VerificationItem(
                    title: 'Residence Proof',
                    description: 'Verify your address with residence proof',
                    icon: Icons.home,
                  ),
                  VerificationItem(
                    title: 'Caste Certificate',
                    description: 'Upload caste certificate for reservation benefits',
                    icon: Icons.assignment,
                  ),
                  VerificationItem(
                    title: 'Bank Account Verification',
                    description: 'Link your bank account for direct benefit transfer',
                    icon: Icons.account_balance,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VerificationItem extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const VerificationItem({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, size: 40, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Navigate to specific verification process
        },
      ),
    );
  }
}