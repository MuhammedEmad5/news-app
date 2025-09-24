import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entity/news_entity.dart';

class NewsCard extends StatelessWidget {
  final ArticleEntity article;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleWishlist;
  const NewsCard({super.key, required this.article, required this.isSaved, required this.onTap, required this.onToggleWishlist});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: article.url,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: (article.urlToImage != null && article.urlToImage!.isNotEmpty)
                      ? CachedNetworkImage(
                          imageUrl: article.urlToImage!,
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Image.asset(
                            'assets/images/app_icon.png',
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                          errorWidget: (_, __, ___) => Image.asset(
                            'assets/images/app_icon.png',
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        )
                      : Image.asset(
                          'assets/images/app_icon.png',
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          DateFormatter.relativeFrom(article.publishedAt),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onToggleWishlist,
                    icon: Icon(isSaved ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                    color: isSaved ? theme.colorScheme.primary : theme.iconTheme.color,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


