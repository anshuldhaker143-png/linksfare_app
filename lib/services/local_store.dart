import 'dart:convert';
import 'dart:io';
import '../models/link_history_item.dart';

class LocalStore {
  static final List<LinkHistoryItem> _memoryHistory = [];
  static bool _autoVerifyLinks = true;

  static File _historyFile() {
    final base = Directory.systemTemp.path;
    return File('$base/linksfare_history.json');
  }

  static File _prefsFile() {
    final base = Directory.systemTemp.path;
    return File('$base/linksfare_prefs.json');
  }

  static Future<List<LinkHistoryItem>> loadHistory() async {
    try {
      final file = _historyFile();
      if (!await file.exists()) return List.of(_memoryHistory);
      final raw = await file.readAsString();
      final decoded = jsonDecode(raw);
      if (decoded is! List) return List.of(_memoryHistory);

      final items = <LinkHistoryItem>[];
      for (var i = 0; i < decoded.length; i++) {
        final entry = decoded[i];
        if (entry is Map) {
          final url = (entry['url'] ?? '').toString().trim();
          if (url.isEmpty) continue;
          final title = (entry['title'] ?? url).toString();
          final kind = (entry['kind'] ?? 'link').toString();
          final millis = int.tryParse((entry['openedAt'] ?? '').toString()) ??
              DateTime.now().millisecondsSinceEpoch;
          final id = (entry['id'] ?? '${millis}_$i').toString();
          items.add(
            LinkHistoryItem(
              id: id,
              title: title,
              url: url,
              kind: kind,
              openedAt: DateTime.fromMillisecondsSinceEpoch(millis),
            ),
          );
        }
      }
      _memoryHistory
        ..clear()
        ..addAll(items);
      return List.of(_memoryHistory);
    } catch (_) {
      return List.of(_memoryHistory);
    }
  }

  static Future<void> saveHistory(List<LinkHistoryItem> items) async {
    _memoryHistory
      ..clear()
      ..addAll(items);
    try {
      final payload = items
          .map((e) => {
                'id': e.id,
                'title': e.title,
                'url': e.url,
                'kind': e.kind,
                'openedAt': e.openedAt.millisecondsSinceEpoch,
              })
          .toList();
      await _historyFile().writeAsString(jsonEncode(payload));
    } catch (_) {}
  }

  static Future<bool> getAutoVerifyLinks() async {
    try {
      final file = _prefsFile();
      if (!await file.exists()) return _autoVerifyLinks;
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map && decoded['autoVerifyLinks'] is bool) {
        _autoVerifyLinks = decoded['autoVerifyLinks'] as bool;
      }
    } catch (_) {}
    return _autoVerifyLinks;
  }

  static Future<void> setAutoVerifyLinks(bool value) async {
    _autoVerifyLinks = value;
    try {
      await _prefsFile().writeAsString(
        jsonEncode({'autoVerifyLinks': value}),
      );
    } catch (_) {}
  }
}
