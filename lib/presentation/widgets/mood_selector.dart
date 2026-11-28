import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/enums.dart';
import '../providers/filter_providers.dart';

class MoodSelector extends ConsumerWidget {
  const MoodSelector({super.key});

  static const _moods = Mood.values;

  static IconData _iconFor(Mood mood) {
    switch (mood) {
      case Mood.study:
        return Icons.menu_book_rounded;
      case Mood.wfc:
        return Icons.laptop_mac_rounded;
      case Mood.groupDiscussion:
        return Icons.groups_rounded;
      case Mood.quietFocus:
        return Icons.self_improvement_rounded;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedMoodProvider);
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 2.9,
      children: _moods.map((mood) {
        final isSelected = selected == mood;
        return _MoodTile(
          label: SpotFormatters.mood(mood),
          icon: _iconFor(mood),
          selected: isSelected,
          onTap: () => ref
              .read(filterProvider.notifier)
              .selectMood(isSelected ? null : mood),
        );
      }).toList(),
    );
  }
}

class _MoodTile extends StatelessWidget {
  const _MoodTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? AppColors.accent : AppColors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: selected ? AppColors.surface : AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (selected)
                const Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: AppColors.accent,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
