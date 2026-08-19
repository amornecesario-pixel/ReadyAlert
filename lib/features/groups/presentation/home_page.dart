import 'package:flutter/material.dart';

import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/status_pill.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) => Opacity(
          opacity: _animationController.value,
          child: Transform.translate(offset: Offset(0, 16 * (1 - _animationController.value)), child: child),
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
          children: <Widget>[
            const PageHeader(
              title: 'Good morning, Alex',
              subtitle: 'Here is the latest readiness snapshot for your teams.',
            ),
            const SizedBox(height: 26),
            const _ReadinessBanner(),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 850 ? 4 : constraints.maxWidth >= 520 ? 2 : 1;
                return GridView.count(
                  crossAxisCount: columns,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: columns == 1 ? 3.2 : 1.5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const <Widget>[
                    _MetricCard(icon: Icons.groups_rounded, value: '24', label: 'Team members', color: Color(0xFF0B6E69)),
                    _MetricCard(icon: Icons.check_circle_rounded, value: '21', label: 'Marked safe', color: Color(0xFF2E8B57)),
                    _MetricCard(icon: Icons.notifications_active_rounded, value: '03', label: 'Unread alerts', color: Color(0xFFD67A1F)),
                    _MetricCard(icon: Icons.access_time_filled_rounded, value: '98%', label: 'Response rate', color: Color(0xFF5665B5)),
                  ],
                );
              },
            ),
            const SizedBox(height: 28),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 780;
                final recent = const _RecentAlerts();
                final team = const _TeamPulse();
                return isWide
                    ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[Expanded(flex: 3, child: recent), const SizedBox(width: 18), Expanded(flex: 2, child: team)])
                    : Column(children: <Widget>[recent, const SizedBox(height: 18), team]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadinessBanner extends StatelessWidget {
  const _ReadinessBanner();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: <Color>[colors.primary, const Color(0xFF15534F)]),
        borderRadius: BorderRadius.circular(22),
        boxShadow: <BoxShadow>[BoxShadow(color: colors.primary.withOpacity(0.2), blurRadius: 22, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.16), shape: BoxShape.circle),
            child: const Icon(Icons.verified_rounded, color: Colors.white),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('All systems ready', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 17)),
                SizedBox(height: 4),
                Text('Your group is connected and ready to respond.', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_rounded, color: Colors.white70),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.icon, required this.value, required this.label, required this.color});

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Icon(icon, color: color),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentAlerts extends StatelessWidget {
  const _RecentAlerts();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const _SectionHeading(title: 'Recent alerts', action: 'View all'),
            const SizedBox(height: 8),
            const _AlertRow(level: 'GREEN', title: 'All clear — morning check-in', detail: 'Today, 8:42 AM', color: Color(0xFF2E8B57)),
            const Divider(height: 1),
            const _AlertRow(level: 'YELLOW', title: 'Team drill reminder', detail: 'Yesterday, 3:15 PM', color: Color(0xFFD67A1F)),
            const Divider(height: 1),
            const _AlertRow(level: 'GREEN', title: 'Member status updated', detail: 'Monday, 10:05 AM', color: Color(0xFF2E8B57)),
          ],
        ),
      ),
    );
  }
}

class _TeamPulse extends StatelessWidget {
  const _TeamPulse();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const _SectionHeading(title: 'Team pulse', action: 'Manage'),
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                SizedBox(
                  width: 92,
                  height: 92,
                  child: Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      CircularProgressIndicator(value: 0.875, strokeWidth: 9, backgroundColor: const Color(0xFFE7EFED), color: Theme.of(context).colorScheme.primary),
                      const Text('87%', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                const SizedBox(width: 18),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Looking good', style: TextStyle(fontWeight: FontWeight.w700)),
                      SizedBox(height: 6),
                      Text('21 of 24 members have checked in.', style: TextStyle(height: 1.35)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const StatusPill(label: '3 members need attention', color: Color(0xFFD67A1F), icon: Icons.info_outline_rounded),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.action});

  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
        TextButton(onPressed: () {}, child: Text(action)),
      ],
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.level, required this.title, required this.detail, required this.color});

  final String level;
  final String title;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: <Widget>[
          Container(width: 9, height: 9, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 3),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          StatusPill(label: level, color: color),
        ],
      ),
    );
  }
}
