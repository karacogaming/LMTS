import 'package:flutter/material.dart';

import '../screens/admin_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/members_screen.dart';
import '../screens/message_board_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/ships_screen.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _authService = AuthService();
  int _selectedIndex = 0;

  late final List<_NavDestination> _destinations = [
    const _NavDestination(
      title: 'Dashboard',
      icon: Icons.dashboard_outlined,
      screen: DashboardScreen(),
    ),
    const _NavDestination(
      title: 'Message Board',
      icon: Icons.forum_outlined,
      screen: MessageBoardScreen(),
    ),
    const _NavDestination(
      title: 'Calendar',
      icon: Icons.calendar_month_outlined,
      screen: CalendarScreen(),
    ),
    const _NavDestination(
      title: 'Members',
      icon: Icons.groups_2_outlined,
      screen: MembersScreen(),
    ),
    const _NavDestination(
      title: 'Profile',
      icon: Icons.badge_outlined,
      screen: ProfileScreen(),
    ),
    const _NavDestination(
      title: 'Ships',
      icon: Icons.rocket_launch_outlined,
      screen: ShipsScreen(),
    ),
    const _NavDestination(
      title: 'Admin',
      icon: Icons.admin_panel_settings_outlined,
      screen: AdminScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selected = _destinations[_selectedIndex];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.voidBlack, AppTheme.deepNavy, Color(0xFF100D0A)],
          ),
        ),
        child: Row(
          children: [
            _Sidebar(
              destinations: _destinations,
              selectedIndex: _selectedIndex,
              onSelected: (index) => setState(() => _selectedIndex = index),
              onLogout: _authService.signOut,
            ),
            Expanded(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TopBar(title: selected.title),
                      const SizedBox(height: 24),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          child: KeyedSubtree(
                            key: ValueKey(selected.title),
                            child: selected.screen,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.onLogout,
  });

  final List<_NavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 256,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 18),
      decoration: BoxDecoration(
        color: AppTheme.voidBlack.withValues(alpha: 0.72),
        border: const Border(right: BorderSide(color: AppTheme.lineSteel)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _BrandLockup(),
            const SizedBox(height: 28),
            Expanded(
              child: ListView.separated(
                itemCount: destinations.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final destination = destinations[index];
                  final isSelected = index == selectedIndex;

                  return _SidebarButton(
                    icon: destination.icon,
                    label: destination.title,
                    isSelected: isSelected,
                    onTap: () => onSelected(index),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: onLogout,
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandLockup extends StatelessWidget {
  const _BrandLockup();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: AppTheme.ember.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.ember),
          ),
          child: const Icon(Icons.shield_outlined, color: AppTheme.ember),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('LMTS Inc.', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              const Text('Command Center'),
            ],
          ),
        ),
      ],
    );
  }
}

class _SidebarButton extends StatelessWidget {
  const _SidebarButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppTheme.ember.withValues(alpha: 0.14)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? AppTheme.ember : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? AppTheme.ember : AppTheme.mutedSteel,
                size: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isSelected ? AppTheme.frost : AppTheme.mutedSteel,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 5),
              const Text('Firebase-ready operations shell'),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.panelNavy,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.lineSteel),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, color: Color(0xFF38D996), size: 10),
              SizedBox(width: 9),
              Text('Firebase linked'),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavDestination {
  const _NavDestination({
    required this.title,
    required this.icon,
    required this.screen,
  });

  final String title;
  final IconData icon;
  final Widget screen;
}
