import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:canal_plus_manager/core/theme/app_theme.dart';
import 'package:canal_plus_manager/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Une fois votre base de données initialisée via Riverpod ou manuellement :
  // final repo = UtilisateurRepository(database);
  // await repo.ensureAdminUser();

  runApp(const ProviderScope(child: CanalPlusManagerApp()));
}

class CanalPlusManagerApp extends ConsumerWidget {
  const CanalPlusManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Canal+ Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
