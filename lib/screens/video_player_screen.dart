import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/link_validator.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String initialUrl;
  const VideoPlayerScreen({
    super.key,
    this.initialUrl = 'https://linksfare.app/l/sample01',
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late final TextEditingController _controller;
  late String _activeUrl;
  bool _isPaused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _activeUrl = widget.initialUrl;
    _controller = TextEditingController(text: widget.initialUrl);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _loadLink() {
    final res = LinkValidator.validate(_controller.text);
    setState(() {
      if (!res.isValid || res.uri == null) {
        _errorText = res.error ?? 'Invalid link';
        return;
      }
      _errorText = null;
      _activeUrl = res.uri.toString();
      _isPaused = false;
    });
  }

  Future<void> _openExternal() async {
    final res = LinkValidator.validate(_activeUrl);
    if (!res.isValid || res.uri == null) {
      setState(() => _errorText = res.error ?? 'Invalid link');
      return;
    }
    final ok = await launchUrl(res.uri!, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      setState(() => _errorText = 'Could not open link externally.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final parsed = Uri.tryParse(_activeUrl);
    final isShort = parsed != null && LinkValidator.isLinksfareShortUrl(parsed);

    return Scaffold(
      appBar: AppBar(title: const Text('Video Player')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0F2119),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0x3834D399)),
            ),
            child: Column(
              children: [
                Icon(
                  _isPaused ? Icons.play_circle_fill : Icons.pause_circle_filled,
                  size: 56,
                  color: const Color(0xFF10B981),
                ),
                const SizedBox(height: 10),
                Text(
                  _isPaused ? 'Paused Preview' : 'Stream Ready',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  _activeUrl,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFA7F3D0), fontSize: 13),
                ),
                if (isShort) ...[
                  const SizedBox(height: 8),
                  const Text(
                    'Linksfare short URL detected (bridge/app-link target)',
                    style: TextStyle(color: Color(0xFF8AA398), fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: 'Media / Stream URL',
              errorText: _errorText,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () => setState(() => _isPaused = !_isPaused),
                  child: Text(_isPaused ? 'Resume' : 'Pause'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: _loadLink,
                  child: const Text('Load Link'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _openExternal,
            icon: const Icon(Icons.open_in_new),
            label: const Text('Open in Browser / Fallback'),
          ),
        ],
      ),
    );
  }
}
