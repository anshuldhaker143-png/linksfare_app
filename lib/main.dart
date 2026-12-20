import 'package:flutter/services.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'models/link_history_item.dart';
import 'screens/help_support_screen.dart';
import 'screens/home_screen.dart';
import 'screens/link_history_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/video_player_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const LinksfareApp());

class LinksfareApp extends StatefulWidget {
  const LinksfareApp({super.key});

  @override
  State<LinksfareApp> createState() => _LinksfareAppState();
}

class _LinksfareAppState extends State<LinksfareApp> {
  final GlobalKey<NavigatorState> _navKey = GlobalKey<NavigatorState>();
  bool _showSplash = true;
  int _index = 0;
  bool _inAppNotifications = true;
  List<String> _alerts = ['Welcome to Linksfare app.'];
  List<LinkHistoryItem> _history = [
    LinkHistoryItem(
      id: '1',
      title: 'Sample Stream Link',
      url: 'https://linksfare.app/l/sample01',
      kind: 'Video',
      openedAt: DateTime.now(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    const MethodChannel('com.linksfare.app/deeplink')
        .setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink') {
        handleIncomingExternalLink(call.arguments?.toString());
      }
    });
    Timer(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  void _pushAlert(String message) {
    final msg = message.trim();
    if (msg.isEmpty || !_inAppNotifications) return;
    setState(() {
      _alerts = [msg, ..._alerts];
    });
  }

  void _openLinkInApp(String rawUrl) {
    final cleanUrl = rawUrl.trim();
    if (cleanUrl.isEmpty) return;
    setState(() {
      _history = [
        LinkHistoryItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: 'Opened Link',
          url: cleanUrl,
          kind: 'Link',
          openedAt: DateTime.now(),
        ),
        ..._history,
      ];
    });
    _pushAlert('Opened in app: $cleanUrl');
    _navKey.currentState?.push(
      MaterialPageRoute(builder: (_) => VideoPlayerScreen(initialUrl: cleanUrl)),
    );
  }

  void handleIncomingExternalLink(String? url) {
    if (url == null || url.trim().isEmpty) return;
    if (_showSplash) {
      setState(() => _showSplash = false);
    }
    _openLinkInApp(url);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        recentLinks: _history,
        onOpenHistory: () => setState(() => _index = 1),
        onOpenLinkInApp: _openLinkInApp,
        onNotify: _pushAlert,
        inAppNotifications: _inAppNotifications,
        onToggleNotifications: (v) => setState(() => _inAppNotifications = v),
        alerts: _alerts,
        onClearAlerts: () => setState(() => _alerts = []),
      ),
      LinkHistoryScreen(
        historyItems: _history,
        onClearHistory: () => setState(() => _history = []),
        onOpenLinkInApp: _openLinkInApp,
      ),
      SettingsScreen(
        inAppNotifications: _inAppNotifications,
        onToggleNotifications: (v) => setState(() => _inAppNotifications = v),
        onOpenHelp: () => _navKey.currentState?.push(
          MaterialPageRoute(builder: (_) => const HelpSupportScreen()),
        ),
      ),
    ];

    return MaterialApp(
      navigatorKey: _navKey,
      title: 'Linksfare',
      debugShowCheckedModeBanner: false,
      theme: LinksfareTheme.darkTheme(),
      home: _showSplash
          ? Scaffold(
              body: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0B2419), Color(0xFF040907)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 78,
                      height: 78,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: LinksfareTheme.surfaceDark,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: LinksfareTheme.emeraldAccent.withOpacity(0.5)),
                      ),
                      child: const Text('L', style: TextStyle(color: LinksfareTheme.emeraldAccent, fontSize: 32, fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(height: 16),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                        children: [
                          TextSpan(text: 'Link', style: TextStyle(color: Colors.white)),
                          TextSpan(text: 'sfare', style: TextStyle(color: LinksfareTheme.emeraldAccent)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text('Stream • Download • Manage', style: TextStyle(color: LinksfareTheme.mintSoft, fontSize: 12)),
                  ],
                ),
              ),
            )
          : Scaffold(
              body: pages[_index],
              bottomNavigationBar: NavigationBar(
                backgroundColor: LinksfareTheme.surfaceDark,
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                destinations: const [
                  NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
                  NavigationDestination(icon: Icon(Icons.history_rounded), label: 'History'),
                  NavigationDestination(icon: Icon(Icons.tune_rounded), label: 'Tools'),
                ],
              ),
            ),
    );
  }
}
