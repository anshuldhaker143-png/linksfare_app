import 'package:flutter/material.dart';
import '../models/link_history_item.dart';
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
  }

  @override
  void didUpdateWidget(covariant LinkHistoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.historyItems != widget.historyItems) {
      _items = List<LinkHistoryItem>.from(widget.historyItems);
      _selectedIndices.clear();
      _selectionMode = false;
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
    widget.onClearHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          _selectionMode
              ? '${_selectedIndices.length} selected'
              : 'Link History',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        actions: [
          if (_items.isNotEmpty && _selectionMode) ...[
            IconButton(
              tooltip: 'Delete Selected',
              icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
              onPressed: _selectedIndices.isEmpty ? null : _deleteSelected,
            ),
            IconButton(
              tooltip: 'Cancel Selection',
              icon: const Icon(Icons.close_rounded, color: LinksfareTheme.mintSoft),
              onPressed: () {
                setState(() {
                  _selectedIndices.clear();
                  _selectionMode = false;
                });
              },
            ),
          ] else if (_items.isNotEmpty) ...[
            IconButton(
              tooltip: 'Select Items',
              icon: const Icon(Icons.checklist_rounded, color: LinksfareTheme.mintSoft),
              onPressed: () => setState(() => _selectionMode = true),
            ),
            IconButton(
              tooltip: 'Clear History',
              icon: const Icon(Icons.delete_sweep_rounded, color: LinksfareTheme.mintSoft),
              onPressed: _clearAll,
            ),
          ],
        ],
      ),
      body: _items.isEmpty
          ? const Center(
              child: Text(
                'No history yet.',
                style: TextStyle(color: LinksfareTheme.mintSoft),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _items.length,
              itemBuilder: (context, idx) {
                final item = _items[idx];
                final isSelected = _selectedIndices.contains(idx);

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: LinksfareTheme.surfaceDark,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? LinksfareTheme.mintSoft
                          : LinksfareTheme.borderSubtle,
                    ),
                  ),
                  child: ListTile(
                    leading: _selectionMode
                        ? Checkbox(
                            value: isSelected,
                            onChanged: (_) => _toggleSelect(idx),
                          )
                        : const Icon(Icons.link_rounded, color: LinksfareTheme.mintSoft),
                    title: Text(
                      item.url,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      '${item.source} • ${_formatTime(item.openedAt)}',
                      style: const TextStyle(
                        color: LinksfareTheme.mintSoft,
                        fontSize: 12,
                      ),
                    ),
                    trailing: _selectionMode
                        ? null
                        : IconButton(
                            tooltip: 'Delete Item',
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: LinksfareTheme.mintSoft,
                            ),
                            onPressed: () => _deleteSingle(idx),
                          ),
                    onLongPress: () {
                      setState(() {
                        _selectionMode = true;
                        _selectedIndices.add(idx);
                      });
                    },
                    onTap: () {
                      if (_selectionMode) {
                        _toggleSelect(idx);
                      } else {
                        widget.onOpenLinkInApp(item.url);
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
