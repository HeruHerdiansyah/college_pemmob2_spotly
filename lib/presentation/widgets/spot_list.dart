import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/spot.dart';
import '../../domain/usecases/filter_spots.dart';
import '../providers/filter_providers.dart';
import 'spot_card.dart';

class SpotList extends ConsumerWidget {
  const SpotList({super.key, required this.spots, required this.onTapSpot});

  final List<Spot> spots;
  final ValueChanged<Spot> onTapSpot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final sort = ref.watch(sortOptionProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Explore All Spots', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 2),
                  Text(
                    '${spots.length} ${spots.length == 1 ? 'place' : 'places'} found',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            _SortButton(sort: sort, onTap: () => _showSortSheet(context, ref)),
          ],
        ),
        const SizedBox(height: 12),
        for (final spot in spots) ...[
          SpotCard(spot: spot, onTap: () => onTapSpot(spot)),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({required this.sort, required this.onTap});

  final SpotSortOption sort;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppConstants.inputRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Tooltip(
          message: 'Sort results',
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.inputRadius),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.swap_vert, size: 16, color: AppColors.ink),
                const SizedBox(width: 6),
                Text(
                  SpotFormatters.sortOption(sort),
                  style: theme.textTheme.labelMedium,
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: AppColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showSortSheet(BuildContext context, WidgetRef ref) {
  final current = ref.read(sortOptionProvider);
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      return Padding(
        padding: const EdgeInsets.fromLTRB(
          AppConstants.pagePadding,
          10,
          AppConstants.pagePadding,
          16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Sort by', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            for (final option in SpotSortOption.values)
              _SortOptionTile(
                label: SpotFormatters.sortOption(option),
                selected: option == current,
                onTap: () {
                  ref.read(filterProvider.notifier).setSort(option);
                  Navigator.of(sheetContext).pop();
                },
              ),
          ],
        ),
      );
    },
  );
}

class _SortOptionTile extends StatelessWidget {
  const _SortOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: selected ? AppColors.softGreen : Colors.transparent,
      borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 20,
                color: selected ? AppColors.primary : AppColors.muted,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
