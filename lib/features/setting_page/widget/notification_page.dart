import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool pushNotifications = true;
  bool emailNotifications = false;
  bool orderUpdates = true;
  bool promotionalEmails = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSwitchTile(
            "Push Notifications",
            "Receive alerts on your device",
            pushNotifications,
            (val) => setState(() => pushNotifications = val),
          ),
          _buildSwitchTile(
            "Email Notifications",
            "Receive updates via email",
            emailNotifications,
            (val) => setState(() => emailNotifications = val),
          ),
          const Divider(height: 32),
          const Text(
            "Activity",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6055D8),
            ),
          ),
          const SizedBox(height: 16),
          _buildSwitchTile(
            "Order Updates",
            "Be notified about your order status",
            orderUpdates,
            (val) => setState(() => orderUpdates = val),
          ),
          _buildSwitchTile(
            "Promotions",
            "Get info about latest deals and offers",
            promotionalEmails,
            (val) => setState(() => promotionalEmails = val),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      value: value,
      activeColor: const Color(0xFF6055D8),
      onChanged: onChanged,
    );
  }
}
