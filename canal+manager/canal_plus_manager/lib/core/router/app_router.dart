import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/auth/login_screen.dart';
import '../../presentation/auth/auth_provider.dart';
import '../../presentation/shell/app_shell.dart';
import '../../presentation/ventes/ventes_list_screen.dart';
import '../../presentation/ventes/vente_detail_screen.dart';
import '../../presentation/ventes/new_vente_wizard.dart';
import '../../presentation/ventes/stock_screen.dart';
import '../../presentation/abonnements/abonnements_list_screen.dart';
import '../../presentation/installations/planning_screen.dart';
import '../../presentation/depannage/kanban_screen.dart';
import '../../presentation/reparations/reparations_pipeline_screen.dart';
import '../../presentation/dashboard/dashboard_screen.dart';
import '../../presentation/clients/clients_list_screen.dart';
import '../../presentation/rapports/rapports_screen.dart';
import '../../presentation/settings/parametres_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuth = authState.valueOrNull ?? false;
      final isLoggingIn = state.uri.toString() == '/login';
      if (!isAuth && !isLoggingIn) return '/login';
      if (isAuth && isLoggingIn) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          // ─── DASHBOARD ───────────────────────────────────────
          GoRoute(
            path: '/dashboard',
            pageBuilder: (context, state) => _fadePage(state, const DashboardScreen()),
          ),
          // ─── CLIENTS ─────────────────────────────────────────
          GoRoute(
            path: '/clients',
            pageBuilder: (context, state) => _fadePage(state, const ClientsListScreen()),
          ),
          // ─── RAPPORTS ────────────────────────────────────────
          GoRoute(
            path: '/rapports',
            pageBuilder: (context, state) => _fadePage(state, const RapportsScreen()),
          ),
          // ─── PARAMETRES ──────────────────────────────────────
          GoRoute(
            path: '/parametres',
            pageBuilder: (context, state) => _fadePage(state, const ParametresScreen()),
          ),
          // ─── MODULE VENTES ─────────────────────────────────
          GoRoute(
            path: '/ventes',
            pageBuilder: (context, state) => _fadePage(state, const VentesListScreen()),
            routes: [
              GoRoute(
                path: 'new',
                pageBuilder: (context, state) => _slidePage(state, const NewVenteWizard()),
              ),
              GoRoute(
                path: ':id',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return _slidePage(state, VenteDetailScreen(venteId: id));
                },
              ),
            ],
          ),
          // ─── STOCK ─────────────────────────────────────────
          GoRoute(
            path: '/stock',
            pageBuilder: (context, state) => _fadePage(state, const StockScreen()),
          ),
          // ─── ABONNEMENTS ───────────────────────────────────
          GoRoute(
            path: '/abonnements',
            pageBuilder: (context, state) => _fadePage(state, const AbonnementsListScreen()),
          ),
          // ─── INSTALLATIONS ─────────────────────────────────
          GoRoute(
            path: '/installations',
            pageBuilder: (context, state) => _fadePage(state, const PlanningScreen()),
          ),
          // ─── DEPANNAGE ─────────────────────────────────────
          GoRoute(
            path: '/depannage',
            pageBuilder: (context, state) => _fadePage(state, const KanbanScreen()),
          ),
          // ─── REPARATIONS ───────────────────────────────────
          GoRoute(
            path: '/reparations',
            pageBuilder: (context, state) => _fadePage(state, const ReparationsPipelineScreen()),
          ),
        ],
      ),
    ],
  );
});

CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (_, animation, __, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

CustomTransitionPage<void> _slidePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (_, animation, __, child) => SlideTransition(
      position: Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero)
          .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
      child: child,
    ),
  );
}
