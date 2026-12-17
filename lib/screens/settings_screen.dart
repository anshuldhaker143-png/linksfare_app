import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  final bool inAppNotifications;
  final ValueChanged<bool> onToggleNotifications;
  final VoidCallback onOpenHelp;

  const SettingsScreen({
    super.key,
    required this.inAppNotifications,
    required this.onToggleNotifications,
    required this.onOpenHelp,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Settings', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            tileColor: LinksfareTheme.surfaceDark,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            activeColor: LinksfareTheme.emeraldAccent,
            title: const Text('In-App Notifications'),
            subtitle: const Text('Show only important status updates inside the app'),
            value: inAppNotifications,
            onChanged: onToggleNotifications,
          ),
          const SizedBox(height: 12),
          ListTile(
            tileColor: LinksfareTheme.surfaceDark,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(Icons.help_outline_rounded, color: LinksfareTheme.mintSoft),
            title: const Text('Help & Support'),
            subtitle: const Text('Guides, FAQs, and app support'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: onOpenHelp,
          ),
        ],
      ),
    );
  }
}
