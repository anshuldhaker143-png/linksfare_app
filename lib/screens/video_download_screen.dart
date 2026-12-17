import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class VideoDownloadScreen extends StatefulWidget {
  final ValueChanged<String>? onNotify;

  const VideoDownloadScreen({super.key, this.onNotify});

  @override
  State<VideoDownloadScreen> createState() => _VideoDownloadScreenState();
}

class _VideoDownloadScreenState extends State<VideoDownloadScreen> {
  final TextEditingController _urlCtrl = TextEditingController(
    text: 'https://linksfare.app/l/sample01',
  );
  String _status = 'Ready to queue local download';

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
  }

  void _queueDownload() {
    final u = _urlCtrl.text.trim();
    if (u.isEmpty) return;
    setState(() => _status = 'Queued: $u');
    widget.onNotify?.call('Download queued: $u');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Video Download', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _urlCtrl,
            decoration: InputDecoration(
              labelText: 'Video URL',
              filled: true,
              fillColor: LinksfareTheme.surfaceDark,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _queueDownload,
            child: const Text('Add to Queue'),
          ),
          const SizedBox(height: 12),
          Text(_status, style: const TextStyle(color: LinksfareTheme.mintSoft)),
        ],
      ),
    );
  }
}
