import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ReadyAlert')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: <Widget>[
          Text('Emergency dashboard', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Your team status and earthquake alerts will appear here.'),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.groups_rounded),
              title: const Text('Team groups'),
              subtitle: const Text('Host and leader assignments'),
              onTap: () {},
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.warning_amber_rounded),
              title: const Text('Tri-alarm alerts'),
              subtitle: const Text('Green, Yellow, and Red earthquake alerts'),
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
