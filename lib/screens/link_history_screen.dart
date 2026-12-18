import 'package:flutter/material.dart';
import '../models/link_history_item.dart';
import '../services/local_store.dart';
import '../theme/app_theme.dart';

class LinkHistoryScreen extends StatefulWidget {
  final List<LinkHistoryItem> historyItems;
  final VoidCallback onClearHistory;
  final ValueChanged<String> onOpenLinkInApp;

  const LinkHistoryScreen({
    super.key,
    required this.historyItems,
    required this.onClearHistory,
    required this.onOpenLinkInApp,
  });

  @override
  State<LinkHistoryScreen> createState() => _LinkHistoryScreenState();
}

class _LinkHistoryScreenState extends State<LinkHistoryScreen> {
  late List<LinkHistoryItem> _items;
  final Set<int> _selectedIndices = {};
  bool _selectionMode = false;

  @override
  void initState() {
    super.initState();
    _items = List<LinkHistoryItem>.from(widget.historyItems);
    _hydrateFromStore();
  }

  Future<void> _hydrateFromStore() async {
    final stored = await LocalStore.loadHistory();
    if (!mounted || stored.isEmpty) return;
    setState(() {
      _items = stored;
      _selectedIndices.clear();
      _selectionMode = false;
    });
  }

  @override
  void didUpdateWidget(covariant LinkHistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.historyItems != widget.historyItems) {
      _items = List<LinkHistoryItem>.from(widget.historyItems);
      _selectedIndices.clear();
      _selectionMode = false;
      LocalStore.saveHistory(_items);
    }
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  void _toggleSelect(int index) {
    setState(() {
      if (_selectedIndices.contains(index)) {
        _selectedIndices.remove(index);
      } else {
        _selectedIndices.add(index);
      }
      if (_selectedIndices.isEmpty) {
        _selectionMode = false;
      }
    });
  }

  void _deleteSingle(int index) {
    setState(() {
      _items.removeAt(index);
      _selectedIndices.clear();
      _selectionMode = false;
    });
    LocalStore.saveHistory(_items);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Removed from history')),
    );
  }

  void _deleteSelected() {
    if (_selectedIndices.isEmpty) return;
    final count = _selectedIndices.length;
    setState(() {
      _items = [
        for (int i = 0; i < _items.length; i++)
          if (!_selectedIndices.contains(i)) _items[i],
      ];
      _selectedIndices.clear();
      _selectionMode = false;
    });
    LocalStore.saveHistory(_items);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted $count selected item(s)')),
    );
  }

  void _clearAll() {
    setState(() {
      _items.clear();
      _selectedIndices.clear();
      _selectionMode = false;
    });
    LocalStore.saveHistory(_items);
    widget.onClearHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectionMode
              ? '${_selectedIndices.length} Selected'
              : 'Link History',
        ),
        actions: [
          if (_selectionMode)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _deleteSelected,
              tooltip: 'Delete Selected',
            )
          else if (_items.isNotEmpty) ...[
            IconButton(
              icon: const Icon(Icons.checklist),
              onPressed: () => setState(() => _selectionMode = true),
              tooltip: 'Select Items',
            ),
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: _clearAll,
              tooltip: 'Clear All',
            ),
          ],
        ],
      ),
      body: _items.isEmpty
          ? const Center(
              child: Text(
                'No history items yet',
                style: TextStyle(color: LinksfareTheme.mistSoft),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = _items[index];
                final selected = _selectedIndices.contains(index);
                return ListTile(
                  tileColor: LinksfareTheme.surfaceDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: selected
                          ? LinksfareTheme.emeraldAccent
                          : Colors.transparent,
                    ),
                  ),
                  leading: _selectionMode
                      ? Checkbox(
                          value: selected,
                          onChanged: (_) => _toggleSelect(index),
                        )
                      : const Icon(
                          Icons.link,
                          color: LinksfareTheme.emeraldAccent,
                        ),
                  title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Text(
                    '${item.url} • ${_formatTime(item.openedAt)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: _selectionMode
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _deleteSingle(index),
                        ),
                  onLongPress: () {
                    setState(() {
                      _selectionMode = true;
                      _selectedIndices.add(index);
                    });
                  },
                  onTap: () {
                    if (_selectionMode) {
                      _toggleSelect(index);
                    } else {
                      widget.onOpenLinkInApp(item.url);
                    }
                  },
                );
              },
            ),
    );
  }
}
