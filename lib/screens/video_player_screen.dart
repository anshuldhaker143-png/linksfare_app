import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String initialUrl;
  final ValueChanged<String>? onLoadNewUrl;

  const VideoPlayerScreen({
    super.key,
    required this.initialUrl,
    this.onLoadNewUrl,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late TextEditingController _urlCtrl;
  late String _activeUrl;
  bool _playing = true;

  @override
  void initState() {
    super.initState();
    _activeUrl = widget.initialUrl;
    _urlCtrl = TextEditingController(text: widget.initialUrl);
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    super.dispose();
  }

  void _applyUrl() {
    final next = _urlCtrl.text.trim();
    if (next.isEmpty) return;
    setState(() {
      _activeUrl = next;
      _playing = true;
    });
    widget.onLoadNewUrl?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Video Player', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 196,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: LinksfareTheme.surfaceDark,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LinksfareTheme.borderSubtle),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _playing ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                  size: 54,
                  color: LinksfareTheme.emeraldAccent,
                ),
                const SizedBox(height: 8),
                Text(
                  _playing ? 'Stream Active' : 'Paused',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  _activeUrl,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _urlCtrl,
            decoration: InputDecoration(
              labelText: 'Media / Stream URL',
              filled: true,
              fillColor: LinksfareTheme.surfaceDark,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () => setState(() => _playing = !_playing),
                  child: Text(_playing ? 'Pause' : 'Play'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: _applyUrl,
                  child: const Text('Load Link'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
