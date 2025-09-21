import 'package:flutter/material.dart';
import 'complaints_list_screen.dart';
import 'news_screen.dart';
import 'profile_screen.dart';
import 'complaint_screen.dart';
import 'notifications_screen.dart';
import 'events_screen.dart';
import 'polls_screen.dart';
import 'map_screen.dart';
import 'achievements_screen.dart';
import 'verification_screen.dart';
import 'volunteer_screen.dart';
import 'budget_tracker_screen.dart';
import 'schemes_screen.dart';
import 'emergency_alert_screen.dart';
import 'community_forum_screen.dart';
import 'appointment_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _userName = "Aayush";
  bool _isVerified = true; // User verification status

  final List<Widget> _pages = [
    const DashboardPage(),
    const ComplaintsListScreen(),
    const CommunityForumScreen(), // Replaced News with Community Forum
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
        title: Row(
          children: [
            Text('Welcome, $_userName!'),
            const SizedBox(width: 5),
            _isVerified
                ? const Icon(Icons.verified, color: Colors.blue, size: 18)
                : const SizedBox(),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.emergency),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const EmergencyAlertScreen()),
              );
            },
            tooltip: 'Emergency Alert',
          ),
        ],
      )
          : null,
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.list_alt), label: 'Complaints'),
          NavigationDestination(icon: Icon(Icons.forum), label: 'Community'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ComplaintScreen()),
          );
        },
        child: const Icon(Icons.add),
      )
          : null,
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Emergency Alert Banner
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const EmergencyAlertScreen()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning, color: Colors.red),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Emergency alerts for urgent issues only',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Hero stats card
              const StatsCard(),
              const SizedBox(height: 24),

              // Quick Actions
              const Text('Quick Actions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const QuickActionsGrid(),
              const SizedBox(height: 24),

              // Upcoming Events
              const UpcomingEventsSection(),
              const SizedBox(height: 24),

              // Government Schemes
              const GovernmentSchemesSection(),
              const SizedBox(height: 24),

              // Recent Updates
              const Text('Recent Updates',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const UpdateTile(
                icon: Icons.announcement,
                title: 'New Development Scheme Announced',
                subtitle: '2 days ago',
                color: Colors.orange,
              ),
              const UpdateTile(
                icon: Icons.construction,
                title: 'Road Repair Work in Progress',
                subtitle: '5 days ago',
                color: Colors.blue,
              ),
              const UpdateTile(
                icon: Icons.medical_services,
                title: 'Free Health Camp Next Week',
                subtitle: '1 week ago',
                color: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatsCard extends StatelessWidget {
  const StatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                StatBlock(label: 'Total Complaints', value: '152', color: Colors.black),
                StatBlock(label: 'Resolved', value: '120', color: Colors.green),
                StatBlock(label: 'Pending', value: '32', color: Colors.orange),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: 120 / 152,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            ),
            const SizedBox(height: 8),
            const Text('79% issues resolved'),
          ],
        ),
      ),
    );
  }
}

class StatBlock extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const StatBlock({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: color.withOpacity(0.8))),
      ],
    );
  }
}

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        ActionCard(
          icon: Icons.report_problem,
          label: 'Register Complaint',
          color: Colors.red,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ComplaintScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.poll,
          label: 'Polls & Surveys',
          color: Colors.blue,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PollsScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.event,
          label: 'Events',
          color: Colors.green,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const EventsScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.map,
          label: 'Problem Heat-Map',
          color: Colors.purple,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MapScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.verified,
          label: 'Document Verification',
          color: Colors.orange,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const VerificationScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.workspace_premium,
          label: 'MLA Achievements',
          color: Colors.teal,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AchievementsScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.people,
          label: 'Volunteer',
          color: Colors.pink,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const VolunteerScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.account_balance_wallet,
          label: 'Budget Tracker',
          color: Colors.indigo,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => BudgetTrackerScreen()),
          ),
        ),
        ActionCard(
          icon: Icons.calendar_today,
          label: 'Book Appointment',
          color: Colors.brown,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AppointmentScreen()),
          ),
        ),
      ],
    );
  }
}

class ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const ActionCard({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UpcomingEventsSection extends StatelessWidget {
  const UpcomingEventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Upcoming Events',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EventsScreen()),
                );
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              EventCard(
                title: 'Public Meeting with MLA',
                date: 'Nov 25, 2023',
                location: 'Town Hall',
              ),
              EventCard(
                title: 'Health Camp',
                date: 'Nov 28, 2023',
                location: 'Community Center',
              ),
              EventCard(
                title: 'Development Scheme Launch',
                date: 'Dec 2, 2023',
                location: 'District Office',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GovernmentSchemesSection extends StatelessWidget {
  const GovernmentSchemesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Government Schemes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SchemesScreen()),
                );
              },
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.house, color: Colors.blue),
                  title: const Text('Pradhan Mantri Awas Yojana'),
                  subtitle: const Text('Housing for all scheme'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigate to scheme details
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.medical_services, color: Colors.green),
                  title: const Text('Ayushman Bharat Yojana'),
                  subtitle: const Text('Health insurance scheme'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigate to scheme details
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class EventCard extends StatelessWidget {
  final String title;
  final String date;
  final String location;

  const EventCard({
    super.key,
    required this.title,
    required this.date,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16),
                  const SizedBox(width: 4),
                  Text(date),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      location,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  // RSVP functionality
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('RSVP Confirmation'),
                      content: const Text('Thank you for confirming your attendance!'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(36),
                ),
                child: const Text('RSVP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UpdateTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const UpdateTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Navigate to update details
      },
    );
  }
}