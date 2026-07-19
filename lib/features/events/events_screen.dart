import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../models/event.dart';
import '../../theme/spacing.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/event_card.dart';
import '../../widgets/loading_widget.dart';

class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventsAsync = ref.watch(eventsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Events')),
      body: eventsAsync.when(
        data: (events) {
          final upcoming = events.where((event) => event.isUpcoming).toList();
          final past = events.where((event) => !event.isUpcoming).toList();

          return DefaultTabController(
            length: 2,
            child: Column(
              children: [
                const TabBar(
                  tabs: [
                    Tab(text: 'Upcoming'),
                    Tab(text: 'Past'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _EventList(
                        events: upcoming,
                        emptyTitle: 'No upcoming events',
                      ),
                      _EventList(
                        events: past,
                        emptyTitle: 'No past events',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const LoadingWidget(message: 'Loading events...'),
        error: (context, error) => const EmptyState(
          title: 'Events unavailable',
          message: 'Could not load event data.',
        ),
      ),
    );
  }
}

class _EventList extends StatelessWidget {
  const _EventList({
    required this.events,
    required this.emptyTitle,
  });

  final List<Event> events;
  final String emptyTitle;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return EmptyState(
        title: emptyTitle,
        message: 'Please check again later.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: events.length,
      separatorBuilder: (context, ignored) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        return EventCard(
          event: events[index],
          onRegister: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Event registration is a placeholder.')),
            );
          },
        );
      },
    );
  }
}
