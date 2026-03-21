// ignore_for_file: unused_import

import 'package:go_router/go_router.dart';
import 'package:trendspark/screens/admin_dashboard.dart';
import 'package:trendspark/screens/home/home_screen.dart';
import 'package:trendspark/screens/auth/login_screen.dart';
import 'package:trendspark/screens/admin/admin_dashboard.dart';
import 'package:trendspark/screens/home_screen.dart';
import 'package:trendspark/screens/login_screen.dart';

// We define the actual list of routes here
final appRoutes = [
  GoRoute(
    path: '/',
    builder: (context, state) => const HomeScreen(),
  ),
  GoRoute(
    path: '/login',
    builder: (context, state) => const LoginScreen(),
  ),
  GoRoute(
    path: '/admin',
    builder: (context, state) => const AdminDashboard(),
  ),
];
