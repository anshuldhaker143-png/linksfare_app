import 'package:flutter/material.dart';
import '../services/local_store.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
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
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _autoVerifyLinks = true;

  @override
  void initState() {
    super.initState();
    _loadPref();
  }

  Future<void> _loadPref() async {
    final val = await LocalStore.getAutoVerifyLinks();
    if (!mounted) return;
    setState(() => _autoVerifyLinks = val);
  }

  Future<void> _toggleAutoVerify(bool val) async {
    setState(() => _autoVerifyLinks = val);
    await LocalStore.setAutoVerifyLinks(val);
  }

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
            value: widget.inAppNotifications,
            onChanged: widget.onToggleNotifications,
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            tileColor: LinksfareTheme.surfaceDark,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            activeColor: LinksfareTheme.emeraldAccent,
            title: const Text('Auto-Verify Links'),
            subtitle: const Text('Validate URL scheme and format before opening'),
            value: _autoVerifyLinks,
            onChanged: _toggleAutoVerify,
          ),
          const SizedBox(height: 12),
          ListTile(
            tileColor: LinksfareTheme.surfaceDark,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const Icon(
              Icons.help_outline_rounded,
              color: LinksfareTheme.mistSoft,
            ),
            title: const Text('Help & Support'),
            subtitle: const Text('Guides, FAQs, and app support'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: widget.onOpenHelp,
          ),
        ],
      ),
    );
  }
}
