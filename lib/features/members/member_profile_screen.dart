import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../theme/colors.dart';
import '../../theme/spacing.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/primary_button.dart';

class MemberProfileScreen extends ConsumerWidget {
  const MemberProfileScreen({super.key, required this.memberId});

  final String memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(membersProvider);
    final chatsAsync = ref.watch(chatsProvider);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Member Profile', leading: BackButton()),
      body: membersAsync.when(
        data: (members) {
          final member = members.where((item) => item.id == memberId).firstOrNull;
          if (member == null) {
            return const EmptyState(
              title: 'Profile not found',
              message: 'This member record is not available.',
            );
          }

          return chatsAsync.when(
            data: (chats) {
              final relatedChats = chats.where((item) => item.memberName == member.name).toList();
              final relatedChat = relatedChats.isEmpty ? null : relatedChats.first;

              return ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 58,
                            backgroundImage: AssetImage(member.photo),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Text(
                            member.name,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${member.occupation} - Batch ${member.batch}',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.muted,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Chip(label: Text(member.city)),
                          const SizedBox(height: AppSpacing.md),
                          PrimaryButton(
                            label: 'Message',
                            icon: Icons.chat_rounded,
                            onPressed: relatedChat == null
                                ? () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Message action is a placeholder.')),
                                    );
                                  }
                                : () => context.push('/chat/${relatedChat.id}'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DetailCard(
                    title: 'About',
                    child: Text(member.about),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DetailCard(
                    title: 'Contact',
                    child: Column(
                      children: [
                        _InfoRow(icon: Icons.email_rounded, label: member.email),
                        const SizedBox(height: 8),
                        _InfoRow(icon: Icons.phone_rounded, label: member.phone),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DetailCard(
                    title: 'Skills',
                    child: Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: member.skills
                          .map((skill) => Chip(label: Text(skill), backgroundColor: AppColors.background))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DetailCard(
                    title: 'Social Links',
                    child: Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: member.socialLinks.entries
                          .map(
                            (entry) => OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('${entry.key} placeholder tapped')),
                                );
                              },
                              icon: const Icon(Icons.link_rounded),
                              label: Text(entry.key),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              );
            },
            loading: () => const LoadingWidget(message: 'Loading profile...'),
            error: (context, error) => const EmptyState(
              title: 'Chat data unavailable',
              message: 'Could not load message links.',
            ),
          );
        },
        loading: () => const LoadingWidget(message: 'Loading profile...'),
        error: (context, error) => const EmptyState(
          title: 'Profile unavailable',
          message: 'Could not load member details.',
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.sm),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(child: Text(label)),
      ],
    );
  }
}

extension _FirstOrNullExtension<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
