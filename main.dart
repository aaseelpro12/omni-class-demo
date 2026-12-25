import 'package:flutter/material.dart';
import 'package:omnichat_ui/omnichat_ui.dart';

void main() => runApp(const OmniChatLabApp());

class OmniChatLabApp extends StatefulWidget {
  const OmniChatLabApp({super.key});

  @override
  State<OmniChatLabApp> createState() => _OmniChatLabAppState();
}

class _OmniChatLabAppState extends State<OmniChatLabApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    final style =
        _isDark ? OmniChatStyle.midnight() : OmniChatStyle.emerald();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OmniChat Lab',
      theme: ThemeData(
        useMaterial3: true,
        brightness: _isDark ? Brightness.dark : Brightness.light,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('OmniChat Lab'),
            actions: [
              IconButton(
                tooltip: _isDark ? 'Emerald (Light)' : 'Midnight (Dark)',
                onPressed: () => setState(() => _isDark = !_isDark),
                icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Chat'),
                Tab(text: 'How It Works'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _KeepAliveChatTab(style: style),
              const _HowItWorksTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _KeepAliveChatTab extends StatefulWidget {
  const _KeepAliveChatTab({required this.style});

  final OmniChatStyle style;

  @override
  State<_KeepAliveChatTab> createState() => _KeepAliveChatTabState();
}

class _KeepAliveChatTabState extends State<_KeepAliveChatTab>
    with AutomaticKeepAliveClientMixin {
  final DemoProvider _provider = DemoProvider();

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return OmniChat(
      provider: _provider,
      style: widget.style,
    );
  }
}

class _HowItWorksTab extends StatelessWidget {
  const _HowItWorksTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'DemoProvider streams a scripted reply.\n\n'
          'Flutter handles TabBar navigation.\n'
          'OmniChat renders the conversation UI.\n'
          'DemoProvider sends text chunks with no API key.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
