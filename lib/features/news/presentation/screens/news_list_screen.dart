import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// imports moved into widgets
import '../controller/news_provider.dart';
import '../controller/wishlist_provider.dart';
import 'wishlist_screen.dart';
import 'news_details_screen.dart';
import '../../../../core/widgets/theme_toggle.dart';
import '../../../../core/providers/connectivity_provider.dart';
// import '../widgets/offline_banner.dart';
import '../widgets/news_card.dart';
import '../widgets/news_card_skeleton.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<NewsProvider>().fetchTopHeadlines());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOnline = context.watch<ConnectivityProvider>().isOnline;
    final wishlistItems = context.watch<WishlistProvider>().items;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Top Headlines',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const WishlistScreen()),
          ),
          icon: const Icon(Icons.favorite),
        ),
        scrolledUnderElevation: 0,
        actions: const [ThemeToggle(), SizedBox(width: 4)],
      ),
      body: Column(
        children: [
          if (!isOnline)
            Container(
              width: double.infinity,
              color: Colors.amber.withValues(alpha: 0.15),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.wifi_off_rounded, color: Colors.amber),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'No internet connection. Showing saved articles.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.amber[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: Consumer<NewsProvider>(
              builder: (context, provider, _) {
                final effectiveStatus = isOnline ? provider.status : NewsStatus.success;
                switch (effectiveStatus) {
                  case NewsStatus.initial:
                  case NewsStatus.loading:
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: 6,
                      itemBuilder: (_, __) => const NewsCardSkeleton(),
                    );
                  case NewsStatus.error:
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(provider.errorMessage ?? 'Unknown error'),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => provider.fetchTopHeadlines(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  case NewsStatus.success:
                    final list = isOnline ? provider.articles : wishlistItems;
                    if (list.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset('assets/images/no_connection.png', width: 160, fit: BoxFit.contain),
                              const SizedBox(height: 12),
                              const Text('No internet connection'),
                              const SizedBox(height: 6),
                              const Text('Save articles to read offline in Wishlist'),
                            ],
                          ),
                        ),
                      );
                    }
                    return RefreshIndicator(
                      onRefresh: () => provider.fetchTopHeadlines(),
                      child: ListView.builder(
                        itemCount: list.length,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemBuilder: (context, index) {
                          final article = list[index];
                          final saved = context.watch<WishlistProvider>().isSaved(article);
                    return NewsCard(
                      article: article,
                      isSaved: saved,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewsDetailsScreen(article: article),
                        ),
                      ),
                      onToggleWishlist: () => context.read<WishlistProvider>().toggle(article),
                    );
                        },
                      ),
                    );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}


