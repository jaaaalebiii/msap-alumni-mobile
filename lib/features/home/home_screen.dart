import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../theme/colors.dart';
import '../../theme/spacing.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/event_card.dart';
import '../../widgets/news_card.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _pageController = PageController();
  int _activePage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eventsAsync = ref.watch(eventsProvider);
    final newsAsync = ref.watch(newsProvider);
    final announcementsAsync = ref.watch(announcementsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () => context.go('/profile'),
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            color: AppColors.primary,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, Alumni Member',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Stay connected with members, events, news and association updates.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          eventsAsync.when(
            data: (events) {
              final banners = events.take(3).toList();
              if (banners.isEmpty) {
                return const SizedBox.shrink();
              }
              return Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) => setState(() => _activePage = index),
                      itemCount: banners.length,
                      itemBuilder: (context, index) {
                        final event = banners[index];
                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(event.banner, fit: BoxFit.cover),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.65),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(AppSpacing.lg),
                                child: Align(
                                  alignment: Alignment.bottomLeft,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        event.title,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        event.location,
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: Colors.white.withValues(alpha: 0.92),
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      banners.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _activePage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _activePage == index ? AppColors.primary : AppColors.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
            loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
            error: (context, error) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'Quick Actions'),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.1,
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            children: [
              _QuickActionCard(
                icon: Icons.groups_rounded,
                label: 'Members',
                onTap: () => context.go('/members'),
              ),
              _QuickActionCard(
                icon: Icons.event_rounded,
                label: 'Events',
                onTap: () => context.go('/events'),
              ),
              _QuickActionCard(
                icon: Icons.photo_library_rounded,
                label: 'Gallery',
                onTap: () => context.push('/gallery'),
              ),
              _QuickActionCard(
                icon: Icons.article_rounded,
                label: 'News',
                onTap: () => context.push('/news'),
              ),
              _QuickActionCard(
                icon: Icons.person_rounded,
                label: 'Profile',
                onTap: () => context.go('/profile'),
              ),
              _QuickActionCard(
                icon: Icons.chat_bubble_rounded,
                label: 'Chats',
                onTap: () => context.go('/chats'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'Latest News'),
          newsAsync.when(
            data: (news) {
              if (news.isEmpty) {
                return const EmptyState(
                  title: 'No news yet',
                  message: 'Association updates will appear here.',
                );
              }
              return Column(
                children: news.take(2).map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: NewsCard(
                      news: item,
                      onReadMore: () => context.push('/news'),
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const SizedBox(height: 120, child: Center(child: CircularProgressIndicator())),
            error: (context, error) => const EmptyState(
              title: 'News not available',
              message: 'Please try again later.',
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'Upcoming Events'),
          eventsAsync.when(
            data: (events) {
              final upcoming = events.where((event) => event.isUpcoming).take(2).toList();
              if (upcoming.isEmpty) {
                return const EmptyState(
                  title: 'No upcoming events',
                  message: 'New events will appear here.',
                );
              }
              return Column(
                children: upcoming
                    .map(
                      (event) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: EventCard(
                          event: event,
                          onRegister: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Register action is a placeholder.')),
                            );
                          },
                        ),
                      ),
                    )
                    .toList(),
              );
            },
            loading: () => const SizedBox(height: 120, child: Center(child: CircularProgressIndicator())),
            error: (context, error) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: 'Announcements'),
          announcementsAsync.when(
            data: (announcements) {
              if (announcements.isEmpty) {
                return const EmptyState(
                  title: 'No announcements',
                  message: 'Association announcements will show here.',
                );
              }
              return Column(
                children: announcements.map((announcement) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                        child: Icon(Icons.campaign_rounded, color: AppColors.primary),
                      ),
                      title: Text(announcement.title),
                      subtitle: Text(announcement.message),
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const SizedBox(height: 120, child: Center(child: CircularProgressIndicator())),
            error: (context, error) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.primary, size: 28),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
