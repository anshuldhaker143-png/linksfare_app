import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FileManagerScreen extends StatefulWidget {
  const FileManagerScreen({super.key});

  @override
  State<FileManagerScreen> createState() => _FileManagerScreenState();
}

class _FileManagerScreenState extends State<FileManagerScreen> {
  String _filter = 'All';
  String? _selectedName;

  final List<Map<String, String>> _files = const [
    {'name': 'clip_1080p.mp4', 'type': 'Video', 'meta': 'Video • 48 MB'},
    {'name': 'notes_guide.pdf', 'type': 'Document', 'meta': 'Document • 1.2 MB'},
    {'name': 'poster_edit.png', 'type': 'Image', 'meta': 'Image • 3.4 MB'},
  ];

  final List<String> _filters = const ['All', 'Video', 'Document', 'Image'];

  @override
  Widget build(BuildContext context) {
    final visible = _filter == 'All'
        ? _files
        : _files.where((f) => f['type'] == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('File Manager', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            children: _filters.map((tag) {
              final active = _filter == tag;
              return ChoiceChip(
                label: Text(tag),
                selected: active,
                onSelected: (_) => setState(() => _filter = tag),
                selectedColor: LinksfareTheme.emeraldAccent,
                backgroundColor: LinksfareTheme.surfaceDark,
                labelStyle: TextStyle(
                  color: active ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: LinksfareTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: LinksfareTheme.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedName == null
                        ? 'Selected: None'
                        : 'Selected: $_selectedName',
                    style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12.5),
                  ),
                ),
                if (_selectedName != null)
                  TextButton(
                    onPressed: () => setState(() => _selectedName = null),
                    child: const Text('Clear'),
                  ),
              ],
            ),
          ),
          ...visible.map((f) {
            final name = f['name'] ?? '';
            final isSelected = _selectedName == name;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                tileColor: LinksfareTheme.surfaceDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(
                    color: isSelected
                        ? LinksfareTheme.emeraldAccent
                        : LinksfareTheme.borderSubtle,
                  ),
                ),
                leading: Icon(
                  Icons.insert_drive_file_rounded,
                  color: isSelected ? LinksfareTheme.emeraldAccent : LinksfareTheme.mintSoft,
                ),
                title: Text(name, style: const TextStyle(color: Colors.white)),
                subtitle: Text(
                  f['meta'] ?? '',
                  style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12),
                ),
                onTap: () => setState(() => _selectedName = name),
              ),
            );
          }),
        ],
      ),
    );
  }
}
