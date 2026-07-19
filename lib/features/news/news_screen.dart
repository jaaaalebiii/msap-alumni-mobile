import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../theme/spacing.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/news_card.dart';

class NewsScreen extends ConsumerWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsAsync = ref.watch(newsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('News')),
      body: newsAsync.when(
        data: (news) {
          if (news.isEmpty) {
            return const EmptyState(
              title: 'No news yet',
              message: 'Association updates will appear here.',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: news.length,
            separatorBuilder: (context, ignored) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              final item = news[index];
              return NewsCard(
                news: item,
                onReadMore: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Read More is a placeholder.')),
                  );
                },
              );
            },
          );
        },
        loading: () => const LoadingWidget(message: 'Loading news...'),
        error: (context, error) => const EmptyState(
          title: 'News unavailable',
          message: 'Could not load news data.',
        ),
      ),
    );
  }
}
