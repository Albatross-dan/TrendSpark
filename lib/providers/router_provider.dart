// ignore_for_file: unused_import

import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trendspark/config/routes.dart';
import 'package:trendspark/providers/auth_provider.dart';
import 'package:trendspark/providers/routes.dart'; // Import the routes here!

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    // Use the routes we defined in the other file
    routes: appRoutes,
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isLoggingIn = state.uri.toString() == '/login';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/';
      return null;
    },
  );
});
