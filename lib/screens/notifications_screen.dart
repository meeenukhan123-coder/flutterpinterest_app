// screens/notifications_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'avatar': 'https://i.pravatar.cc/150?img=1',
      'message': 'Ali saved your Pin',
      'time': '2m ago',
      'pin': 'https://picsum.photos/seed/pin1/60/60',
    },
    {
      'avatar': 'https://i.pravatar.cc/150?img=2',
      'message': 'Sara liked your board',
      'time': '15m ago',
      'pin': 'https://picsum.photos/seed/pin2/60/60',
    },
    {
      'avatar': 'https://i.pravatar.cc/150?img=3',
      'message': 'Usman started following you',
      'time': '1h ago',
      'pin': null,
    },
    {
      'avatar': 'https://i.pravatar.cc/150?img=4',
      'message': 'Hina commented on your Pin',
      'time': '3h ago',
      'pin': 'https://picsum.photos/seed/pin3/60/60',
    },
    {
      'avatar': 'https://i.pravatar.cc/150?img=5',
      'message': 'Bilal saved your Pin',
      'time': '5h ago',
      'pin': 'https://picsum.photos/seed/pin4/60/60',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F8F8),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          'Notifications',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notif = _notifications[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(notif['avatar']),
            ),
            title: Text(
              notif['message'],
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            subtitle: Text(
              notif['time'],
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            trailing: notif['pin'] != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                notif['pin'],
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            )
                : null,
          );
        },
      ),
    );
  }
}