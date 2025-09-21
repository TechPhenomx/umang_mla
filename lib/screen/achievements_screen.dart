import 'package:flutter/material.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MLA Achievements'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          AchievementCard(
            title: 'Road Construction',
            description: '10km of new roads built in the constituency',
            imagePath: 'assets/images/road_construction.jpg',
          ),
          AchievementCard(
            title: 'Water Supply Project',
            description: '24x7 water supply to 5 villages',
            imagePath: 'assets/images/water_project.jpg',
          ),
          AchievementCard(
            title: 'School Renovation',
            description: '5 government schools renovated',
            imagePath: 'assets/images/school_renovation.jpg',
          ),
          AchievementCard(
            title: 'Healthcare Center',
            description: 'New healthcare center with modern facilities',
            imagePath: 'assets/images/healthcare_center.jpg',
          ),
          AchievementCard(
            title: 'Solar Power Initiative',
            description: 'Solar panels installed in public buildings',
            imagePath: 'assets/images/solar_power.jpg',
          ),
        ],
      ),
    );
  }
}

class AchievementCard extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;

  const AchievementCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(description),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () {
                        // Share achievement
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.thumb_up),
                      onPressed: () {
                        // Like achievement
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}