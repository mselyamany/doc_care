import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Setting",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSettingItem(
            icon: Icons.notifications_none,
            text: "Notification",
            onTap: () {
              context.push(Approuter.notificationPage);
            },
          ),
          const Divider(),
          _buildSettingItem(
            icon: Icons.help_outline,
            text: "FAQ",
            onTap: () {
              context.push(Approuter.faqPage);
            },
          ),
          const Divider(),
          _buildSettingItem(
            icon: Icons.lock_outline,
            text: "Security",
            onTap: () {
              context.push(Approuter.securityPage);
            },
          ),
          const Divider(),
          _buildSettingItem(
            icon: Icons.language,
            text: "Language",
            onTap: () {
              context.push(Approuter.languagePage);
            },
          ),
          const Divider(),
          _buildSettingItem(
            icon: Icons.logout,
            text: "Logout",
            onTap: () async {
              final supabase = Supabase.instance.client;
              await supabase.auth.signOut();
              context.go(Approuter.boarding);
            },
            color: Colors.red,
          ),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color color = Colors.black,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        text,
        style: TextStyle(color: color, fontSize: 16),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: color),
      onTap: onTap,
    );
  }
}
