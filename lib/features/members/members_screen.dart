import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../models/member.dart';
import '../../theme/spacing.dart';
import '../../widgets/app_search_bar.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/member_card.dart';
import '../../widgets/section_header.dart';

class MembersScreen extends ConsumerStatefulWidget {
  const MembersScreen({super.key});

  @override
  ConsumerState<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends ConsumerState<MembersScreen> {
  final _searchController = TextEditingController();
  String? _selectedBatch;
  String? _selectedProfession;
  String? _selectedCity;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final membersAsync = ref.watch(membersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: membersAsync.when(
        data: (members) {
          final filtered = _filterMembers(members);
          final batches = members.map((member) => member.batch.toString()).toSet().toList()..sort();
          final professions = members.map((member) => member.occupation).toSet().toList()..sort();
          final cities = members.map((member) => member.city).toSet().toList()..sort();

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              AppSearchBar(
                controller: _searchController,
                hintText: 'Search members',
                onChanged: (_) => setState(() {}),
                onClear: () {
                  _searchController.clear();
                  setState(() {});
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Filters'),
              _FilterSection(
                title: 'Batch',
                options: batches,
                selectedValue: _selectedBatch,
                onSelected: (value) => setState(() => _selectedBatch = value),
              ),
              const SizedBox(height: AppSpacing.md),
              _FilterSection(
                title: 'Profession',
                options: professions,
                selectedValue: _selectedProfession,
                onSelected: (value) => setState(() => _selectedProfession = value),
              ),
              const SizedBox(height: AppSpacing.md),
              _FilterSection(
                title: 'City',
                options: cities,
                selectedValue: _selectedCity,
                onSelected: (value) => setState(() => _selectedCity = value),
              ),
              const SizedBox(height: AppSpacing.sm),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedBatch = null;
                      _selectedProfession = null;
                      _selectedCity = null;
                      _searchController.clear();
                    });
                  },
                  child: const Text('Clear Filters'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (filtered.isEmpty)
                const EmptyState(
                  title: 'No members found',
                  message: 'Try changing your search or filters.',
                )
              else
                ...filtered.map(
                  (member) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: MemberCard(
                      member: member,
                      onTap: () => context.push('/member/${member.id}'),
                    ),
                  ),
                ),
            ],
          );
        },
        loading: () => const LoadingWidget(message: 'Loading members...'),
        error: (context, error) => const EmptyState(
          title: 'Members unavailable',
          message: 'Could not load members right now.',
        ),
      ),
    );
  }

  List<Member> _filterMembers(List<Member> members) {
    final query = _searchController.text.trim().toLowerCase();
    return members.where((member) {
      final matchesQuery = query.isEmpty ||
          member.name.toLowerCase().contains(query) ||
          member.occupation.toLowerCase().contains(query) ||
          member.city.toLowerCase().contains(query);
      final matchesBatch = _selectedBatch == null || member.batch.toString() == _selectedBatch;
      final matchesProfession = _selectedProfession == null || member.occupation == _selectedProfession;
      final matchesCity = _selectedCity == null || member.city == _selectedCity;
      return matchesQuery && matchesBatch && matchesProfession && matchesCity;
    }).toList();
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.options,
    required this.selectedValue,
    required this.onSelected,
  });

  final String title;
  final List<String> options;
  final String? selectedValue;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: selectedValue == null,
              onSelected: (selected) => onSelected(null),
            ),
            ...options.map(
              (option) => ChoiceChip(
                label: Text(option),
                selected: selectedValue == option,
                onSelected: (selected) => onSelected(selected ? option : null),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
