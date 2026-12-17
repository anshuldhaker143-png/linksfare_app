import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = const [
      ('Where do downloads happen?', 'Downloads are managed inside the app with clean status updates.'),
      ('How do notifications work?', 'Only important alerts appear in-app, and you can toggle them in Settings.'),
      ('How do I view past links?', 'Open Link History anytime from Home or the navigation bar.'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Help & Support', style: Theme.of(context).textTheme.headlineSmall),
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
                Text(q, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(a, style: const TextStyle(color: LinksfareTheme.mintSoft, fontSize: 13)),
              ],
            ),
          );
        },
      ),
    );
  }
}
