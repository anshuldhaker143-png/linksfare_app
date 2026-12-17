import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  final bool enabled;
  final List<String> alerts;
  final VoidCallback onClear;

  const NotificationsScreen({
    super.key,
    required this.enabled,
    required this.alerts,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Notifications', style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          if (alerts.isNotEmpty)
            TextButton(onPressed: onClear, child: const Text('Clear')),
        ],
      ),
      body: !enabled
          ? const Center(child: Text('In-app notifications are turned off in Settings.'))
          : alerts.isEmpty
              ? const Center(child: Text('No important updates right now.'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: alerts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => ListTile(
                    tileColor: LinksfareTheme.surfaceDark,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    leading: const Icon(Icons.notifications_active_rounded, color: LinksfareTheme.emeraldAccent),
                    title: Text(alerts[i]),
                  ),
                ),
    );
  }
}
