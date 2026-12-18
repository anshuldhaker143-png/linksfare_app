import 'package:flutter/material.dart';
import '../models/link_history_item.dart';
import '../theme/app_theme.dart';

class SearchScreen extends StatefulWidget {
  final List<LinkHistoryItem> items;
  final ValueChanged<String> onOpenLinkInApp;

  const SearchScreen({
    super.key,
    required this.items,
    required this.onOpenLinkInApp,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _queryCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _queryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = q.isEmpty
        ? widget.items
        : widget.items.where((item) {
            return item.title.toLowerCase().contains(q) ||
                item.url.toLowerCase().contains(q) ||
                item.kind.toLowerCase().contains(q);
          }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Search', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _queryCtrl,
            onChanged: (val) => setState(() => _query = val),
            decoration: InputDecoration(
              hintText: 'Search links or history...',
              prefixIcon: const Icon(Icons.search_rounded, color: LinksfareTheme.emeraldAccent),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, color: LinksfareTheme.mintSoft),
                      onPressed: () {
                        _queryCtrl.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: LinksfareTheme.surfaceDark,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 14),
          if (results.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: LinksfareTheme.surfaceDark,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: LinksfareTheme.borderSubtle),
              ),
              child: const Text(
                'No matching links found.',
                textAlign: TextAlign.center,
                style: TextStyle(color: LinksfareTheme.mintSoft),
              ),
            )
          else
            ...results.map((item) {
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
                    item.url,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12),
                  ),
                  onTap: () => widget.onOpenLinkInApp(item.url),
                ),
              );
            }),
        ],
      ),
    );
  }
}
