import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'You just received 50 points!',
        'message': 'Your scan was recorded successfully.',
        'time': '2 hours ago',
        'icon': Icons.card_giftcard,
        'read': true,
      },
      {
        'title': 'Recycling Center Nearby',
        'message': 'A recycling center is 2 km away from you.',
        'time': '5 hours ago',
        'icon': Icons.location_on,
        'read': true,
      },
      {
        'title': 'New Rewards Available',
        'message': 'Check out the latest rewards you can redeem!',
        'time': '1 day ago',
        'icon': Icons.card_giftcard,
        'read': false,
      },
      {
        'title': 'Weekly Challenge',
        'message': 'Recycle 10 KG this week to earn bonus points!',
        'time': '2 days ago',
        'icon': Icons.emoji_events,
        'read': false,
      },
      {
        'title': 'Payment Received',
        'message': 'Your points have been converted to RM5.00',
        'time': '3 days ago',
        'icon': Icons.attach_money,
        'read': true,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(child: Text('Mute Notifications')),
              const PopupMenuItem(child: Text('Mark all as read')),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: (notification['read'] as bool)
                      ? Colors.grey.shade200
                      : Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  notification['icon'] as IconData,
                  color: (notification['read'] as bool)
                      ? Colors.grey.shade600
                      : Colors.green.shade700,
                ),
              ),
              title: Text(
                notification['title'] as String,
                style: TextStyle(
                  fontWeight: (notification['read'] as bool)
                      ? FontWeight.normal
                      : FontWeight.bold,
                ),
              ),
              subtitle: Text(notification['message'] as String),
              trailing: Text(
                notification['time'] as String,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              onTap: () => _showNotificationDetail(context, notification),
            ),
          );
        },
      ),
    );
  }

  void _showNotificationDetail(
    BuildContext context,
    Map<String, dynamic> notification,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(notification['title']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(notification['icon'], size: 48, color: Colors.green),
            const SizedBox(height: 16),
            Text(notification['message']),
            const SizedBox(height: 8),
            Text(
              'Time: ${notification['time']}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
