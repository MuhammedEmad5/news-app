import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entity/news_entity.dart';
import '../controller/wishlist_provider.dart';
import '../../../../core/widgets/theme_toggle.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailsScreen extends StatelessWidget {
  final ArticleEntity article;
  const NewsDetailsScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wishlist = context.watch<WishlistProvider>();
    final isSaved = wishlist.isSaved(article);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: const SizedBox.shrink(),
        actions: [
          IconButton(
            onPressed: () => wishlist.toggle(article),
            icon: Icon(isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded),
          ),
          const ThemeToggle(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: article.url,
              child: (article.urlToImage != null && article.urlToImage!.isNotEmpty)
                  ? CachedNetworkImage(
                      imageUrl: article.urlToImage!,
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Image.asset(
                        'assets/images/app_icon.png',
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                      errorWidget: (_, __, ___) => Image.asset(
                        'assets/images/app_icon.png',
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                    )
                  : Image.asset(
                      'assets/images/app_icon.png',
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.contain,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${DateFormatter.relativeFrom(article.publishedAt)} • ${article.author ?? article.source.name}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    article.content ?? article.description ?? 'Full article not available.',
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => Share.share('${article.title}\n${article.url}'),
                        icon: const Icon(Icons.share_rounded),
                        label: const Text('Share'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


