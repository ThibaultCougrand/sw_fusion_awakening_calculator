import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/presentation/awakening_calc_page.dart';
import 'package:sw_fusion_awakening_calculator/src/infrastructure/router/i_router.dart';
import 'package:sw_fusion_awakening_calculator/src/infrastructure/router/not_found_screen.dart';

/// Implémentation de GoRouter
class MyGoRouter implements IRouter {
  MyGoRouter(this.ref);

  final Ref ref;

  /// Obtenir le router
  @override
  RouterConfig<Object> getRouter() {
    ///* Répository de l'Auth
    //final authRepository = ref.watch(authRepositoryProvider);
    return GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: false,
      // redirect: (context, state) {
      //   final isLoggedIn = authRepository.getUser() != null;
      //   final path = state.uri.path;

      //   ///* Redirection pour utilisateur connecté
      //   if (isLoggedIn) {
      //     if (path == '/login') {
      //       return '/';
      //     }

      //     ///* Redirection pour utilisateur déconnecté
      //     /// TODO : Gestion du mode hors ligne
      //   } else {
      //     if (!path.startsWith('/login')) {
      //       return '/login';
      //     }
      //   }
      //   return null;
      // },
      // refreshListenable: GoRouterRefreshStream(authRepository.getAuthState()),
      routes: [
        GoRoute(
          path: '/',
          name: AppRoute.home.name,
          builder: (context, state) => const AwakeningCalcPage(),
        ),
      ],
      errorBuilder: (context, state) => const NotFoundScreen(),
    );
  }

  @override
  void goNamed(BuildContext context, String name) {
    context.goNamed(name);
  }

  @override
  void goNamedWithParams(
    BuildContext context,
    String name,
    Map<String, String> params,
  ) {
    context.goNamed(name, pathParameters: params);
  }

  @override
  void pushNamed(BuildContext context, String name) {
    context.pushNamed(name);
  }

  @override
  void pop(BuildContext context) {
    context.pop();
  }
}
