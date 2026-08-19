import 'package:flutter/material.dart';

import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/status_pill.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
        children: <Widget>[
          PageHeader(
            title: 'Tri-alarm center',
            subtitle: 'Stay updated on the latest earthquake communication.',
            action: FilledButton.icon(
              onPressed: () => _showSendAlertSheet(context),
              icon: const Icon(Icons.campaign_rounded),
              label: const Text('Send alert'),
            ),
          ),
          const SizedBox(height: 28),
          const _ActiveAlertCard(),
          const SizedBox(height: 24),
          Text('ALERT LEVELS', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.2, color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          const _AlertLevelCard(
            level: 'Green',
            title: 'All clear',
            description: 'Normal conditions. Continue regular activities and stay prepared.',
            color: Color(0xFF2E8B57),
            icon: Icons.check_circle_rounded,
          ),
          const _AlertLevelCard(
            level: 'Yellow',
            title: 'Be alert',
            description: 'A possible concern is reported. Check in with your team and prepare to move.',
            color: Color(0xFFD67A1F),
            icon: Icons.warning_amber_rounded,
          ),
          const _AlertLevelCard(
            level: 'Red',
            title: 'Take action',
            description: 'Immediate response is required. Follow your safety procedure and report your status.',
            color: Color(0xFFC44747),
            icon: Icons.priority_high_rounded,
          ),
          const SizedBox(height: 18),
          Text('RECENT ACTIVITY', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.2, color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 10),
          const _ActivityTile(icon: Icons.check_circle_rounded, color: Color(0xFF2E8B57), title: 'All clear — morning check-in', detail: 'Alex Mendoza · Today, 8:42 AM'),
          const _ActivityTile(icon: Icons.warning_amber_rounded, color: Color(0xFFD67A1F), title: 'Team drill reminder', detail: 'Jordan Reyes · Yesterday, 3:15 PM'),
        ],
      ),
    );
  }

  void _showSendAlertSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => const _SendAlertSheet(),
    );
  }
}

class _ActiveAlertCard extends StatelessWidget {
  const _ActiveAlertCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF0D49B)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.info_rounded, color: Color(0xFFD67A1F), size: 28),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Active team update', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                SizedBox(height: 5),
                Text('A Yellow-level drill reminder is active. Please check in with your group leader.', style: TextStyle(height: 1.4)),
                SizedBox(height: 12),
                StatusPill(label: '21 / 24 responded', color: Color(0xFFD67A1F)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertLevelCard extends StatelessWidget {
  const _AlertLevelCard({required this.level, required this.title, required this.description, required this.color, required this.icon});

  final String level;
  final String title;
  final String description;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, color: color),
        ),
        title: Row(children: <Widget>[Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(width: 8), StatusPill(label: level, color: color)]),
        subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text(description)),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({required this.icon, required this.color, required this.title, required this.detail});

  final IconData icon;
  final Color color;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(detail),
      ),
    );
  }
}

class _SendAlertSheet extends StatefulWidget {
  const _SendAlertSheet();

  @override
  State<_SendAlertSheet> createState() => _SendAlertSheetState();
}

class _SendAlertSheetState extends State<_SendAlertSheet> {
  String _selectedLevel = 'Yellow';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 4, 24, MediaQuery.viewInsetsOf(context).bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text('Send a team alert', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Choose an alert level. Your group will be notified immediately.'),
          const SizedBox(height: 20),
          SegmentedButton<String>(
            segments: const <ButtonSegment<String>>[
              ButtonSegment(value: 'Green', label: Text('Green'), icon: Icon(Icons.check_circle_outline_rounded)),
              ButtonSegment(value: 'Yellow', label: Text('Yellow'), icon: Icon(Icons.warning_amber_rounded)),
              ButtonSegment(value: 'Red', label: Text('Red'), icon: Icon(Icons.priority_high_rounded)),
            ],
            selected: <String>{_selectedLevel},
            onSelectionChanged: (selection) => setState(() => _selectedLevel = selection.first),
          ),
          const SizedBox(height: 16),
          const TextField(maxLines: 3, decoration: InputDecoration(labelText: 'Message', hintText: 'Share important instructions with your team...')),
          const SizedBox(height: 18),
          FilledButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.send_rounded), label: const Text('Send to my team')),
        ],
      ),
    );
  }
}
