import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  List<NotificationItem> _notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() async {
    // In a real app, you would fetch notifications from a server
    // For now, we'll use some sample data
    setState(() {
      _notifications = [
        NotificationItem(
          id: '1',
          title: 'New Development Scheme',
          message: 'A new development scheme has been announced for your area. Check the news section for details.',
          date: DateTime.now().subtract(const Duration(hours: 2)),
          isRead: false,
          type: 'announcement',
        ),
        NotificationItem(
          id: '2',
          title: 'Complaint Status Update',
          message: 'Your complaint about road repairs has been approved and work will begin next week.',
          date: DateTime.now().subtract(const Duration(days: 1)),
          isRead: true,
          type: 'complaint',
        ),
        NotificationItem(
          id: '3',
          title: 'MLA Visit Scheduled',
          message: 'MLA will be visiting your constituency next week for a public meeting.',
          date: DateTime.now().subtract(const Duration(days: 3)),
          isRead: true,
          type: 'event',
        ),
        NotificationItem(
          id: '4',
          title: 'New Health Camp',
          message: 'A health camp will be organized in your area next month. Stay tuned for details.',
          date: DateTime.now().subtract(const Duration(days: 5)),
          isRead: true,
          type: 'health',
        ),
        NotificationItem(
          id: '5',
          title: 'Water Supply Interruption',
          message: 'There will be a temporary water supply interruption in your area tomorrow for maintenance work.',
          date: DateTime.now().subtract(const Duration(days: 7)),
          isRead: true,
          type: 'alert',
        ),
      ];
    });
  }

  void _markAsRead(String id) {
    setState(() {
      _notifications = _notifications.map((notification) {
        if (notification.id == id) {
          return NotificationItem(
            id: notification.id,
            title: notification.title,
            message: notification.message,
            date: notification.date,
            isRead: true,
            type: notification.type,
          );
        }
        return notification;
      }).toList();
    });
  }

  void _clearAllNotifications() {
    setState(() {
      _notifications = [];
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications cleared')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (_notifications.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: _clearAllNotifications,
              tooltip: 'Clear All',
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const Center(
        child: Text(
          'No notifications yet',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            color: notification.isRead ? Colors.white : Colors.blue[50],
            child: ListTile(
              contentPadding: const EdgeInsets.all(16.0),
              leading: _getNotificationIcon(notification.type),
              title: Text(
                notification.title,
                style: TextStyle(
                  fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.message),
                  const SizedBox(height: 8),
                  Text(
                    DateFormat('MMM dd, yyyy - hh:mm a').format(notification.date),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              trailing: !notification.isRead
                  ? IconButton(
                icon: const Icon(Icons.mark_as_unread, size: 20),
                onPressed: () => _markAsRead(notification.id),
                tooltip: 'Mark as read',
              )
                  : null,
              onTap: () {
                if (!notification.isRead) {
                  _markAsRead(notification.id);
                }
              },
            ),
          );
        },
      ),
    );
  }

  Icon _getNotificationIcon(String type) {
    switch (type) {
      case 'announcement':
        return const Icon(Icons.announcement, color: Colors.orange);
      case 'complaint':
        return const Icon(Icons.report_problem, color: Colors.red);
      case 'event':
        return const Icon(Icons.event, color: Colors.green);
      case 'health':
        return const Icon(Icons.medical_services, color: Colors.blue);
      case 'alert':
        return const Icon(Icons.warning, color: Colors.amber);
      default:
        return const Icon(Icons.notifications, color: Colors.grey);
    }
  }
}

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime date;
  final bool isRead;
  final String type;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    required this.isRead,
    required this.type,
  });
}