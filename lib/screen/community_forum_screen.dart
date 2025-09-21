import 'package:flutter/material.dart';

class CommunityForumScreen extends StatelessWidget {
  const CommunityForumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Forum'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Search functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Create new discussion
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildDiscussionTile(
            'Park Maintenance Issue',
            'The community park needs cleaning and maintenance',
            'Rajesh Kumar',
            '125 comments',
            Icons.park,
            Colors.green,
          ),
          _buildDiscussionTile(
            'Road Repair Needed',
            'The main road has many potholes causing accidents',
            'Priya Singh',
            '89 comments',
            Icons.add_road_sharp,
            Colors.blue,
          ),
          _buildDiscussionTile(
            'Water Supply Problem',
            'No water supply in Sector 5 for 3 days',
            'Amit Verma',
            '64 comments',
            Icons.water,
            Colors.blue,
          ),
          _buildDiscussionTile(
            'Street Light Not Working',
            'Several street lights not working in our area',
            'Neha Sharma',
            '42 comments',
            Icons.light,
            Colors.amber,
          ),
          _buildDiscussionTile(
            'Garbage Collection Issue',
            'Garbage not being collected regularly',
            'Mohammad Khan',
            '38 comments',
            Icons.delete,
            Colors.brown,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Create new discussion
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDiscussionTile(
      String title, String description, String author, String comments, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description, maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(author, style: const TextStyle(fontSize: 12)),
                const Spacer(),
                Text(comments, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
        onTap: () {
          // Navigate to discussion details
        },
      ),
    );
  }
}