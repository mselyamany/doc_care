import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  bool _notifications = true;
  bool _sound = true;
  bool _vibrate = true;
  bool _appUpdates = false;
  bool _specialOffers = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text('Notification'),
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSettingItem(
            text: "Notification from DocNow",
            isSwitch: true,
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          const Divider(height: 1),
          _buildSettingItem(
            text: "Sound",
            isSwitch: true,
            value: _sound,
            onChanged: (v) => setState(() => _sound = v),
          ),
          const Divider(height: 1),
          _buildSettingItem(
            text: "Vibrate",
            isSwitch: true,
            value: _vibrate,
            onChanged: (v) => setState(() => _vibrate = v),
          ),
          const Divider(height: 1),
          _buildSettingItem(
            text: "App Updates",
            isSwitch: true,
            value: _appUpdates,
            onChanged: (v) => setState(() => _appUpdates = v),
          ),
          const Divider(height: 1),
          _buildSettingItem(
            text: "Special Offers",
            isSwitch: true,
            value: _specialOffers,
            onChanged: (v) => setState(() => _specialOffers = v),
          ),
          const Divider(height: 1),
        ],
      ),
    );
  }
}

Widget _buildSettingItem({
  required String text,
  required bool isSwitch,
  required bool value,
  required ValueChanged<bool> onChanged,
  bool enabled = true,
  Color color = Colors.black,
}) {
  return ListTile(
    title: Text(
      text,
      style: TextStyle(
        color: enabled ? color : Colors.black54,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
    trailing: isSwitch
        ? Switch.adaptive(
            value: value,
            onChanged: enabled ? onChanged : null,
            activeColor: const Color(0xFF247CFF),
          )
        : null,
    onTap: enabled && !isSwitch ? () => onChanged(!value) : null,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
  );
}
