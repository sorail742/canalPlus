import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../auth/auth_provider.dart';

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  static const _navItems = [
    _NavItem(icon: Icons.dashboard_outlined, activeIcon: Icons.dashboard, label: 'Dashboard', path: '/dashboard'),
    _NavItem(icon: Icons.people_outline, activeIcon: Icons.people, label: 'Clients', path: '/clients'),
    _NavItem(icon: Icons.shopping_cart_outlined, activeIcon: Icons.shopping_cart, label: 'Ventes', path: '/ventes'),
    _NavItem(icon: Icons.subscriptions_outlined, activeIcon: Icons.subscriptions, label: 'Abonnements', path: '/abonnements'),
    _NavItem(icon: Icons.handyman_outlined, activeIcon: Icons.handyman, label: 'Installations', path: '/installations'),
    _NavItem(icon: Icons.router_outlined, activeIcon: Icons.router, label: 'Stock', path: '/stock'),
    _NavItem(icon: Icons.support_agent_outlined, activeIcon: Icons.support_agent, label: 'Tickets', path: '/depannage'),
    _NavItem(icon: Icons.build_outlined, activeIcon: Icons.build, label: 'Réparations', path: '/reparations'),
    _NavItem(icon: Icons.bar_chart_outlined, activeIcon: Icons.bar_chart, label: 'Rapports', path: '/rapports'),
    _NavItem(icon: Icons.settings_outlined, activeIcon: Icons.settings, label: 'Paramètres', path: '/parametres'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= AppBreakpoints.desktop;
    final isTablet = width >= AppBreakpoints.tablet && width < AppBreakpoints.desktop;
    final location = GoRouterState.of(context).uri.toString();

    if (isDesktop || isTablet) {
      return Scaffold(
        body: Row(
          children: [
            _Sidebar(
              items: _navItems,
              currentPath: location,
              extended: isDesktop,
              onLogout: () => ref.read(authProvider.notifier).logout(),
            ),
            Expanded(child: child),
          ],
        ),
      );
    }

    // Bottom nav items (only first 5)
    final bottomItems = _navItems.take(5).toList();
    final selectedIndex = _calculateIndex(location, bottomItems);

    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [BoxShadow(color: Color(0x15000000), blurRadius: 12, offset: Offset(0, -4))],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex.clamp(0, bottomItems.length - 1),
          onTap: (i) => context.go(bottomItems[i].path),
          items: bottomItems
              .map((e) => BottomNavigationBarItem(
                    icon: Icon(e.icon),
                    activeIcon: Icon(e.activeIcon),
                    label: e.label,
                  ))
              .toList(),
        ),
      ),
    );
  }

  int _calculateIndex(String location, List<_NavItem> items) {
    for (int i = 0; i < items.length; i++) {
      if (location.startsWith(items[i].path)) return i;
    }
    return 0;
  }
}

// ── Sidebar Desktop ─────────────────────────────────────────────────────────

class _Sidebar extends StatelessWidget {
  final List<_NavItem> items;
  final String currentPath;
  final bool extended;
  final VoidCallback onLogout;

  const _Sidebar({
    required this.items,
    required this.currentPath,
    required this.extended,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: extended ? AppDimensions.sidebarWidth : 72,
      color: AppColors.canalBlack,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.canalRed,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Text('C+', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
                    ),
                  ),
                  if (extended) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('CANAL+', style: AppTextStyles.titleLarge.copyWith(color: Colors.white)),
                        Text('Manager', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary, fontSize: 11)),
                      ]),
                    ),
                  ],
                ],
              ),
            ),
          ),

          const Divider(color: Colors.white10, height: 1),
          const SizedBox(height: AppDimensions.sm),

          // Nav items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                final isActive = currentPath.startsWith(item.path);
                return _SidebarItem(
                  item: item,
                  isActive: isActive,
                  extended: extended,
                  onTap: () => context.go(item.path),
                );
              },
            ),
          ),

          const Divider(color: Colors.white10, height: 1),
          // Logout
          Padding(
            padding: const EdgeInsets.all(AppDimensions.sm),
            child: _SidebarItem(
              item: const _NavItem(icon: Icons.logout, activeIcon: Icons.logout, label: 'Déconnexion', path: ''),
              isActive: false,
              extended: extended,
              onTap: onLogout,
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final _NavItem item;
  final bool isActive;
  final bool extended;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.item,
    required this.isActive,
    required this.extended,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.canalRed.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: isActive
                ? const Border(left: BorderSide(color: AppColors.canalRed, width: 3))
                : null,
          ),
          child: Row(
            children: [
              Icon(
                isActive ? item.activeIcon : item.icon,
                color: isActive ? Colors.white : AppColors.textTertiary,
                size: 20,
              ),
              if (extended) ...[
                const SizedBox(width: 12),
                Text(
                  item.label,
                  style: TextStyle(
                    color: isActive ? Colors.white : AppColors.textTertiary,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String path;
  const _NavItem({required this.icon, required this.activeIcon, required this.label, required this.path});
}
