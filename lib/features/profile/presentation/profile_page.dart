import 'package:flutter/material.dart';

import '../../../shared/widgets/page_header.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
        children: <Widget>[
          const PageHeader(
            title: 'Your profile',
            subtitle: 'Keep your contact information and account secure.',
          ),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: <Widget>[
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: Color(0xFFD9F1ED),
                    child: Text(
                      'AM',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF0B6E69)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Alex Mendoza', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        SizedBox(height: 4),
                        Text('alex.mendoza@example.com'),
                      ],
                    ),
                  ),
                  FilledButton.tonal(onPressed: () {}, child: const Text('Edit')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('ACCOUNT', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.2, color: colors.onSurfaceVariant)),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: const Text('Personal information'),
                  subtitle: const Text('Name, phone number, and avatar'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 72),
                ListTile(
                  leading: const Icon(Icons.lock_outline_rounded),
                  title: const Text('Password and security'),
                  subtitle: const Text('Update your password'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 72),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_none_rounded),
                  title: const Text('Alert notifications'),
                  subtitle: const Text('Receive team emergency updates'),
                  value: true,
                  onChanged: (_) {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
