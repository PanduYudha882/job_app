import 'package:flutter/material.dart';
import 'pages/components_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UI Kit Dashboard',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0.5,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.grey),
        ),
      ),
      home: const ComponentsPage(), 
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF5D78FF)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: Color(0xFF5D78FF))),
                SizedBox(height: 10),
                Text('Main Menu', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.grid_view_rounded, color: Color(0xFF5D78FF)),
            title: const Text('Components'),
            onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const ComponentsPage()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications, color: Color(0xFF00BFA5)),
            title: const Text('Notification'),
            trailing: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
            onTap: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const NotificationPage()));
            },
          ),
        ],
      ),
    );
  }
}

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNotificationCard(
            title: 'Apply Success',
            subtitle: 'You have applied for a job in Queenify Group as UI Designer',
            time: '10h ago',
            isUnread: true,
          ),
          const SizedBox(height: 16),
          _buildNotificationCard(
            title: 'Complete your profile',
            subtitle: 'Please verify your profile information to continue using this app',
            time: '10h ago',
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard({required String title, required String subtitle, required String time, required bool isUnread}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isUnread ? const Color(0xFFE8F1FE) : const Color(0xFFEEEEEE), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14, height: 1.4)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.access_time_filled_rounded, size: 16, color: Color(0xFFBDBDBD)),
                  const SizedBox(width: 6),
                  Text(time, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
                ],
              ),
              if (isUnread)
                const Text('Mark as read', style: TextStyle(color: Color(0xFF5D78FF), fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}