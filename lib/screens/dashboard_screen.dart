import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/glass_panel.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 460,
        mainAxisExtent: 220,
        mainAxisSpacing: 18,
        crossAxisSpacing: 18,
      ),
      children: const [
        _DashboardCard(
          icon: Icons.campaign_outlined,
          title: 'Message of the Day',
          body:
              'Command channel online. Review fleet readiness, member movement, and scheduled operations before deployment.',
        ),
        _DashboardCard(
          icon: Icons.event_available_outlined,
          title: 'Upcoming Events',
          body:
              'No live calendar feed yet. Firebase-backed operation schedules will appear here once enabled.',
        ),
        _DashboardCard(
          icon: Icons.radar_outlined,
          title: 'Recent Org Activity',
          body:
              'Activity tracking is standing by for Firestore data: roster updates, messages, ship changes, and admin actions.',
        ),
        _QuickActionsCard(),
      ],
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.ember, size: 30),
          const SizedBox(height: 18),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text(body),
        ],
      ),
    );
  }
}

class _QuickActionsCard extends StatelessWidget {
  const _QuickActionsCard();

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.bolt_outlined, color: AppTheme.ember, size: 30),
          const SizedBox(height: 18),
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_comment_outlined),
                label: const Text('Post Update'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.event_outlined),
                label: const Text('Schedule Op'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_add_alt_1_outlined),
                label: const Text('Invite Member'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
