import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Event> events = [
      Event(
        title: 'Public Meeting with MLA',
        description: 'Discuss local issues and development plans with our MLA',
        date: DateTime.now().add(const Duration(days: 2)),
        location: 'Town Hall, Main Street',
        imagePath: 'assets/images/public_meeting.jpg',
      ),
      Event(
        title: 'Health Camp',
        description: 'Free health checkups and medical consultations',
        date: DateTime.now().add(const Duration(days: 5)),
        location: 'Community Center, Sector 5',
        imagePath: 'assets/images/health_camp.jpg',
      ),
      Event(
        title: 'Development Scheme Launch',
        description: 'Inauguration of new development projects in the constituency',
        date: DateTime.now().add(const Duration(days: 7)),
        location: 'District Office Complex',
        imagePath: 'assets/images/development_launch.jpg',
      ),
      Event(
        title: 'Education Fair',
        description: 'Information about scholarships and educational opportunities',
        date: DateTime.now().add(const Duration(days: 10)),
        location: 'City Convention Center',
        imagePath: 'assets/images/education_fair.jpg',
      ),
      Event(
        title: 'Sports Tournament',
        description: 'Annual inter-colony sports competition',
        date: DateTime.now().add(const Duration(days: 14)),
        location: 'Municipal Stadium',
        imagePath: 'assets/images/sports_tournament.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upcoming Events'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return EventCard(event: event);
        },
      ),
    );
  }
}

class Event {
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String imagePath;

  Event({
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.imagePath,
  });
}

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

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
                image: AssetImage(event.imagePath),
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
                  event.title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(event.description),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16),
                    const SizedBox(width: 8),
                    Text(DateFormat('MMM dd, yyyy').format(event.date)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text(event.location)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        // Add to calendar
                      },
                      child: const Text('Add to Calendar'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // RSVP for event
                      },
                      child: const Text('RSVP'),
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