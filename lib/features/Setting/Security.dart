import 'package:flutter/material.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  bool _rememberPassword = true;
  bool _faceId = false;
  bool _pin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Security'),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        children: [
          _switchTile(
            title: 'Remember password',
            value: _rememberPassword,
            onChanged: (v) => setState(() => _rememberPassword = v),
          ),
          _thinDivider(context),
          _switchTile(
            title: 'Face ID',
            value: _faceId,
            onChanged: (v) => setState(() => _faceId = v),
          ),
          _thinDivider(context),
          _switchTile(
            title: 'PIN',
            value: _pin,
            onChanged: (v) => setState(() => _pin = v),
          ),
          _thinDivider(context),
          _navTile(
            title: 'Google Authenticator',
            onTap: () {},
          ),
          _thinDivider(context),
        ],
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
  }) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: enabled ? Colors.black : Colors.black54,
        ),
      ),
      trailing: Switch.adaptive(
        value: value,
        onChanged: enabled ? onChanged : null,
        activeColor: const Color(0xFF247CFF),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      onTap: enabled ? () => onChanged(!value) : null,
    );
  }

  Widget _navTile({required String title, required VoidCallback onTap}) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.black87),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    );
  }

  Widget _thinDivider(BuildContext context) => Divider(
        height: 1,
        thickness: 0.5,
        indent: 16,
        endIndent: 0,
        color: Theme.of(context).dividerColor,
      );
}
