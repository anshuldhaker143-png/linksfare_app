import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = const [
      (
        'What is Linksfare?',
        'Linksfare is a focused workspace to open links, stream or download supported media, manage local files, and keep searchable history.',
      ),
      (
        'Where do downloads happen?',
        'Downloads are managed inside the app with clean status updates.',
      ),
      (
        'How do notifications work?',
        'Only important alerts appear in-app, and you can toggle them in Settings.',
      ),
      (
        'How do I view and manage past links?',
        'Open Link History from Home or the bottom bar. Tap to open, long-press or use the checklist icon to select items, or use the trash icon on a row to remove one entry.',
      ),
      (
        'How do I test opening a link?',
        'Copy any supported URL, open it from the Home quick-open card or Video Player, and verify playback or loading.',
      ),
      (
        'Will converted links open directly in the app?',
        'Currently, links open inside the app once pasted or selected. Direct opening from external apps (App Links) requires Android intent filters plus assetlinks.json on the domain.',
      ),
      (
        'How do I share Linksfare?',
        'Tap Share App on the Home grid to share the app link and overview using your device share sheet.',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Help & Support',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final (q, a) = faqs[i];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LinksfareTheme.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LinksfareTheme.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  q,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  a,
                  style: const TextStyle(
                    color: LinksfareTheme.mintSoft,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
