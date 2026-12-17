class LinkHistoryItem {
  final String id;
  final String title;
  final String url;
  final String kind;
  final DateTime openedAt;

  const LinkHistoryItem({
    required this.id,
    required this.title,
    required this.url,
    required this.kind,
    required this.openedAt,
  });
}
