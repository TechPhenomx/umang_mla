import 'package:flutter/material.dart';

class PollsScreen extends StatelessWidget {
  const PollsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Polls & Surveys')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PollCard(
            question: 'What should be the priority for development in our area?',
            options: ['Roads', 'Water Supply', 'Healthcare', 'Education'],
            endDate: '2025-11-30',
          ),
          PollCard(
            question: 'How would you rate the current garbage collection system?',
            options: ['Excellent', 'Good', 'Average', 'Poor'],
            endDate: '2025-12-05',
          ),
          PollCard(
            question: 'Which festival should we organize a community event for?',
            options: ['Diwali', 'Holi', 'Christmas', 'Eid'],
            endDate: '2025-12-15',
          ),
        ],
      ),
    );
  }
}

class PollCard extends StatefulWidget {
  final String question;
  final List<String> options;
  final String endDate;

  const PollCard({
    super.key,
    required this.question,
    required this.options,
    required this.endDate,
  });

  @override
  State<PollCard> createState() => _PollCardState();
}

class _PollCardState extends State<PollCard> {
  String? _selectedOption;
  bool _voted = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.question,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Column(
              children: widget.options.map((option) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _selectedOption == option
                          ? Colors.orange
                          : Colors.grey,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: RadioListTile<String>(
                    title: Text(option),
                    value: option,
                    groupValue: _selectedOption,
                    activeColor: Colors.orange,
                    onChanged: _voted
                        ? null // disable selection after vote
                        : (value) {
                      setState(() => _selectedOption = value);
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Ends on: ${widget.endDate}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                ElevatedButton(
                  onPressed: _voted || _selectedOption == null
                      ? null
                      : () {
                    setState(() => _voted = true);
                    // TODO: send vote to backend here
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                        Text('Vote submitted: $_selectedOption'),
                      ),
                    );
                  },
                  child: Text(_voted ? 'Voted' : 'Vote'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
