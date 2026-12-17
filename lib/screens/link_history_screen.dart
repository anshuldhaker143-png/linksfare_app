import 'package:flutter/material.dart';
import '../models/link_history_item.dart';
import '../theme/app_theme.dart';

class LinkHistoryScreen extends StatelessWidget {
  final List<LinkHistoryItem> historyItems;
  final VoidCallback onClearHistory;
  final ValueChanged<String> onOpenLinkInApp;

  const LinkHistoryScreen({
    super.key,
    required this.historyItems,
    required this.onClearHistory,
    required this.onOpenLinkInApp,
  });

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Link History', style: Theme.of(context).textTheme.headlineSmall),
        actions: [
          if (historyItems.isNotEmpty)
            IconButton(
              tooltip: 'Clear History',
              icon: const Icon(Icons.delete_sweep_rounded, color: LinksfareTheme.mintSoft),
              onPressed: onClearHistory,
            ),
        ],
      ),
      body: historyItems.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.history_toggle_off_rounded, size: 48, color: LinksfareTheme.mintSoft),
                    SizedBox(height: 10),
                    Text(
                      'No links in history yet',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Opened links will appear here for quick replay.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: historyItems.length,
              itemBuilder: (context, idx) {
                final item = historyItems[idx];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    tileColor: LinksfareTheme.surfaceDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: LinksfareTheme.borderSubtle),
                    ),
                    leading: const Icon(Icons.link_rounded, color: LinksfareTheme.emeraldAccent),
                    title: Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${item.kind} • ${_formatTime(item.openedAt)} • ${item.url}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12),
                    ),
                    trailing: const Icon(Icons.play_arrow_rounded, color: LinksfareTheme.emeraldAccent),
                    onTap: () => onOpenLinkInApp(item.url),
                  ),
                );
              },
            ),
    );
  }
}
