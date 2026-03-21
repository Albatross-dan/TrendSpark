import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Ensure these paths match your actual folder names
import 'package:trendspark/providers/auth_provider.dart';
import 'package:trendspark/services/firestore_service.dart';
import 'package:trendspark/widgets/trend_card.dart';
import 'package:trendspark/models/trend.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watches the user's auth state
    final appUserAsync = ref.watch(appUserProvider);
    // Reads the firestore service we defined in the other file
    final firestoreService = ref.read(firestoreServiceProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text(
              'TrendSpark',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: -1),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              appUserAsync.when(
                data: (user) => user?.isAdmin == true
                    ? IconButton(
                        icon: const Icon(Icons.admin_panel_settings,
                            color: Colors.redAccent),
                        onPressed: () => context.push('/admin'),
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(width: 8),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverToBoxAdapter(
              child: Text("🔥 Global Hot Topics",
                  style: Theme.of(context).textTheme.titleLarge),
            ),
          ),
          StreamBuilder<List<Trend>>(
            stream: firestoreService.getTrendsStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const SliverFillRemaining(
                    child: Center(child: Text("No trends found.")));
              }

              final trends = snapshot.data!;

              return SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return TrendCard(trend: trends[index])
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.1);
                  },
                  childCount: trends.length,
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.public), label: 'Global'),
          NavigationDestination(icon: Icon(Icons.map), label: 'Countries'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border), label: 'Saved'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
