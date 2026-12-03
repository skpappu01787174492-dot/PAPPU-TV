import 'package:flutter/material.dart';

void main() => runApp(const PappuTvApp());

class PappuTvApp extends StatelessWidget {
  const PappuTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PAPPU TV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE50914),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  final sections = const ['Home', 'Movies', 'Series', 'Search', 'Settings'];
  final titles = const [
    'Featured collection',
    'Action movies',
    'Drama & stories',
    'Recently added',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PAPPU TV',
            style: TextStyle(color: Color(0xFFE50914), fontWeight: FontWeight.w900)),
        actions: [
          IconButton(
            tooltip: 'Server settings',
            onPressed: _serverDialog,
            icon: const Icon(Icons.dns_outlined),
          ),
          const SizedBox(width: 18),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selected,
            onDestinationSelected: (value) => setState(() => selected = value),
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.home_outlined), label: Text('Home')),
              NavigationRailDestination(icon: Icon(Icons.movie_outlined), label: Text('Movies')),
              NavigationRailDestination(icon: Icon(Icons.tv_outlined), label: Text('Series')),
              NavigationRailDestination(icon: Icon(Icons.search), label: Text('Search')),
              NavigationRailDestination(icon: Icon(Icons.settings_outlined), label: Text('Settings')),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: selected == 4
                ? _settings()
                : ListView(
                    padding: const EdgeInsets.all(28),
                    children: [
                      Container(
                        height: 210,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF5B1018), Color(0xFF191923)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text('PAPPU TV', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text('Your personal streaming space'),
                            SizedBox(height: 14),
                            Text('Connect your video server in Settings to begin.',
                                style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ),
                      for (final title in titles) ...[
                        const SizedBox(height: 26),
                        Text(title, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 112,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: 6,
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemBuilder: (context, index) => Focus(
                              child: Builder(builder: (context) {
                                final focused = Focus.of(context).hasFocus;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 120),
                                  width: 160,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF292932),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: focused ? const Color(0xFFE50914) : Colors.transparent,
                                      width: 3,
                                    ),
                                  ),
                                  child: Text('Demo ${index + 1}'),
                                );
                              }),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _settings() => ListView(
        padding: const EdgeInsets.all(28),
        children: [
          Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 18),
          ListTile(
            leading: const Icon(Icons.dns_outlined),
            title: const Text('Video server'),
            subtitle: const Text('Add or change your server address'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _serverDialog,
          ),
          const ListTile(
            leading: Icon(Icons.palette_outlined),
            title: Text('Appearance'),
            subtitle: Text('Theme options will be added in a later update'),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Version'),
            subtitle: Text('1.0.0 — starter demo'),
          ),
        ],
      );

  void _serverDialog() {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add video server'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'https://your-server.example',
            labelText: 'Server URL',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(content: Text('Demo only: server connection is not enabled yet.')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
