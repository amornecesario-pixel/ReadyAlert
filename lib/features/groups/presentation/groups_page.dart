import 'package:flutter/material.dart';

import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/status_pill.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
        children: <Widget>[
          PageHeader(
            title: 'My teams',
            subtitle: 'Manage your groups and stay connected to volunteers.',
            action: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.add_rounded), label: const Text('Create group')),
          ),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(15)),
                        child: Icon(Icons.school_rounded, color: colors.onPrimaryContainer),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('PNHS Red Cross Youth', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                            SizedBox(height: 4),
                            Text('Polomolok National High School'),
                          ],
                        ),
                      ),
                      const StatusPill(label: 'Active', color: Color(0xFF2E8B57)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 15),
                  Row(
                    children: <Widget>[
                      const Expanded(child: _GroupStat(value: '24', label: 'Members')),
                      const Expanded(child: _GroupStat(value: '3', label: 'Leaders')),
                      const Expanded(child: _GroupStat(value: '87%', label: 'Checked in')),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      _MemberAvatar(initials: 'JR', color: Color(0xFFBFDCD5)),
                      _MemberAvatar(initials: 'KS', color: Color(0xFFFFD8B5)),
                      _MemberAvatar(initials: 'ML', color: Color(0xFFD8D2F0)),
                      _MemberAvatar(initials: 'TN', color: Color(0xFFFFC9CE)),
                      _MemberAvatar(initials: '+20', color: Color(0xFFE4EAE8)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text('MEMBER STATUS', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.2, color: colors.onSurfaceVariant)),
          const SizedBox(height: 10),
          const _MemberTile(name: 'Jordan Reyes', role: 'Team leader', initials: 'JR', status: 'Checked in', statusColor: Color(0xFF2E8B57), avatarColor: Color(0xFFBFDCD5)),
          const _MemberTile(name: 'Kyla Santos', role: 'Volunteer', initials: 'KS', status: 'Checked in', statusColor: Color(0xFF2E8B57), avatarColor: Color(0xFFFFD8B5)),
          const _MemberTile(name: 'Miguel Lim', role: 'Volunteer', initials: 'ML', status: 'Needs check-in', statusColor: Color(0xFFD67A1F), avatarColor: Color(0xFFD8D2F0)),
          const _MemberTile(name: 'Trisha Navarro', role: 'Volunteer', initials: 'TN', status: 'Offline', statusColor: Color(0xFF7D8885), avatarColor: Color(0xFFFFC9CE)),
        ],
      ),
    );
  }
}

class _GroupStat extends StatelessWidget {
  const _GroupStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 3),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  const _MemberAvatar({required this.initials, required this.color});

  final String initials;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(radius: 20, backgroundColor: color, child: Text(initials, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)));
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.name, required this.role, required this.initials, required this.status, required this.statusColor, required this.avatarColor});

  final String name;
  final String role;
  final String initials;
  final String status;
  final Color statusColor;
  final Color avatarColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        leading: CircleAvatar(backgroundColor: avatarColor, child: Text(initials, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(role),
        trailing: StatusPill(label: status, color: statusColor),
      ),
    );
  }
}
