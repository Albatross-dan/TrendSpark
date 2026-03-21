import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
// 1. MAKE SURE THIS IMPORT IS CORRECT:
import 'package:trendspark/providers/router_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // 2. Wrap with ProviderScope
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 3. This line "watches" the global provider we created
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'TrendSpark',
      debugShowCheckedModeBanner: false,
      routerConfig: router, // 4. This uses the configuration from the provider
    );
  }
}
