import 'package:flutter/material.dart';
import 'share_app_screen.dart';
import '../models/link_history_item.dart';
import '../theme/app_theme.dart';
import 'file_converter_screen.dart';
import 'file_manager_screen.dart';
import 'help_support_screen.dart';
import 'notifications_screen.dart';
import 'search_screen.dart';
import 'settings_screen.dart';
import 'video_download_screen.dart';
import 'video_player_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<LinkHistoryItem> recentLinks;
  final VoidCallback onOpenHistory;
  final ValueChanged<String> onOpenLinkInApp;
  final ValueChanged<String> onNotify;
  final bool inAppNotifications;
  final ValueChanged<bool> onToggleNotifications;
  final List<String> alerts;
  final VoidCallback onClearAlerts;

  const HomeScreen({
    super.key,
    required this.recentLinks,
    required this.onOpenHistory,
    required this.onOpenLinkInApp,
    required this.onNotify,
    required this.inAppNotifications,
    required this.onToggleNotifications,
    required this.alerts,
    required this.onClearAlerts,
  });

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final latestUrl = recentLinks.isNotEmpty
        ? recentLinks.first.url
        : 'https://linksfare.app/l/sample01';

    final tools = [
      ('Video Player', Icons.play_circle_fill_rounded, VideoPlayerScreen(initialUrl: latestUrl)),
      ('Video Download', Icons.download_rounded, VideoDownloadScreen(onNotify: onNotify)),
      ('File Manager', Icons.folder_copy_rounded, const FileManagerScreen()),
      ('File Converter', Icons.transform_rounded, FileConverterScreen(onNotify: onNotify)),
      ('Search', Icons.search_rounded, SearchScreen(items: recentLinks, onOpenLinkInApp: onOpenLinkInApp)),
      ('Notifications', Icons.notifications_rounded, NotificationsScreen(enabled: inAppNotifications, alerts: alerts, onClear: onClearAlerts)),
      ('Settings', Icons.settings_rounded, SettingsScreen(inAppNotifications: inAppNotifications, onToggleNotifications: onToggleNotifications, onOpenHelp: () => _open(context, const HelpSupportScreen()))),
      ('Help & Support', Icons.help_outline_rounded, const HelpSupportScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        titleSpacing: 16,
        title: RichText(
          text: TextSpan(
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            children: const [
              TextSpan(text: 'Link', style: TextStyle(color: Colors.white)),
              TextSpan(text: 'sfare', style: TextStyle(color: LinksfareTheme.emeraldAccent)),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _open(context, NotificationsScreen(enabled: inAppNotifications, alerts: alerts, onClear: onClearAlerts)),
            icon: Icon(
              inAppNotifications ? Icons.notifications_active_outlined : Icons.notifications_off_outlined,
              color: LinksfareTheme.mintSoft,
            ),
          ),
          IconButton(
            onPressed: onOpenHistory,
            icon: const Icon(Icons.history_rounded, color: LinksfareTheme.emeraldAccent),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF132E23), Color(0xFF07130E)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: LinksfareTheme.emeraldAccent.withOpacity(0.28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('FOCUSED WORKSPACE', style: TextStyle(color: LinksfareTheme.emeraldAccent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.4)),
                const SizedBox(height: 8),
                const Text('Stream, download & organize without noise', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700, height: 1.25)),
                const SizedBox(height: 10),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => onOpenLinkInApp(latestUrl),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: LinksfareTheme.surfaceElevated,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: LinksfareTheme.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.link_rounded, color: LinksfareTheme.emeraldAccent, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Open in app: $latestUrl', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Media & Files', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tools.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.35,
            ),
            itemBuilder: (context, i) {
              final (label, icon, page) = tools[i];
              return InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _open(context, page),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: LinksfareTheme.surfaceDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: LinksfareTheme.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(color: LinksfareTheme.surfaceElevated, borderRadius: BorderRadius.circular(10)),
                        child: Icon(icon, color: LinksfareTheme.emeraldAccent, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
