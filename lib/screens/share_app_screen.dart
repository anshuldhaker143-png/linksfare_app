import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class ShareAppScreen extends StatelessWidget {
  const ShareAppScreen({super.key});

  static const String shareUrl = 'https://linksfare.app/download';
  static const String shareText = 'Download Linksfare App: $shareUrl';

  Future<void> _launchExternal(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      await Share.share(shareText);
    }
  }

  @override
  Widget build(BuildContext context) {
    final encodedText = Uri.encodeComponent(shareText);
    final encodedUrl = Uri.encodeComponent(shareUrl);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Share App', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: LinksfareTheme.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LinksfareTheme.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Share Linksfare',
                  style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  shareUrl,
                  style: TextStyle(color: LinksfareTheme.mintSoft, fontSize: 13),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(const ClipboardData(text: shareUrl));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Share link copied!')),
                        );
                      }
                    },
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('Copy Link'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Direct Share',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton.icon(
                onPressed: () => _launchExternal(context, 'https://wa.me/?text=$encodedText'),
                icon: const Icon(Icons.chat_rounded, size: 18),
                label: const Text('WhatsApp'),
              ),
              OutlinedButton.icon(
                onPressed: () => _launchExternal(
                  context,
                  'https://t.me/share/url?url=$encodedUrl&text=${Uri.encodeComponent('Download Linksfare App')}',
                ),
                icon: const Icon(Icons.send_rounded, size: 18),
                label: const Text('Telegram'),
              ),
              OutlinedButton.icon(
                onPressed: () => Share.share(shareText),
                icon: const Icon(Icons.camera_alt_outlined, size: 18),
                label: const Text('Instagram'),
              ),
              OutlinedButton.icon(
                onPressed: () => Share.share(shareText),
                icon: const Icon(Icons.share_rounded, size: 18),
                label: const Text('More Apps'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
