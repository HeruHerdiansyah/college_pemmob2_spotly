import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/enums.dart';
import '../providers/filter_providers.dart';

Future<void> showFilterBottomSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const FilterBottomSheet(),
  );
}

class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  late Set<Facility> _facilities;
  late NoiseLevel? _noise;
  late double? _minRating;
  late PriceTier _priceTier;

  static const _ratingOptions = <(String, double?)>[
    ('Any', null),
    ('4.0+', 4.0),
    ('4.5+', 4.5),
  ];

  TextStyle _chipLabel(BuildContext context, {required bool selected}) {
    return Theme.of(context).textTheme.labelMedium!.copyWith(
      color: selected ? AppColors.surface : AppColors.ink,
      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
    );
  }

  @override
  void initState() {
    super.initState();
    final current = ref.read(filterProvider);
    _facilities = Set<Facility>.of(current.facilities);
    _noise = current.noise;
    _minRating = current.minRating;
    _priceTier = current.priceTier;
  }

  void _resetDraft() {
    setState(() {
      _facilities = <Facility>{};
      _noise = null;
      _minRating = null;
      _priceTier = PriceTier.any;
    });
  }

  void _apply() {
    ref
        .read(filterProvider.notifier)
        .applyAdvanced(
          facilities: _facilities,
          noise: _noise,
          minRating: _minRating,
          priceTier: _priceTier,
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Filters',
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      TextButton(
                        onPressed: _resetDraft,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _SectionLabel('Facilities'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final facility in Facility.values)
                        FilterChip(
                          label: Text(SpotFormatters.facility(facility)),
                          labelStyle: _chipLabel(
                            context,
                            selected: _facilities.contains(facility),
                          ),
                          selected: _facilities.contains(facility),
                          onSelected: (_) => setState(() {
                            if (!_facilities.remove(facility)) {
                              _facilities.add(facility);
                            }
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel('Noise level'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('Any'),
                        labelStyle: _chipLabel(
                          context,
                          selected: _noise == null,
                        ),
                        selected: _noise == null,
                        onSelected: (_) => setState(() => _noise = null),
                      ),
                      for (final noise in NoiseLevel.values)
                        ChoiceChip(
                          label: Text(SpotFormatters.noise(noise)),
                          labelStyle: _chipLabel(
                            context,
                            selected: _noise == noise,
                          ),
                          selected: _noise == noise,
                          onSelected: (_) => setState(() => _noise = noise),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel('Minimum rating'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (label, value) in _ratingOptions)
                        ChoiceChip(
                          label: Text(label),
                          labelStyle: _chipLabel(
                            context,
                            selected: _minRating == value,
                          ),
                          selected: _minRating == value,
                          onSelected: (_) => setState(() => _minRating = value),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _SectionLabel('Price tier'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tier in PriceTier.values)
                        ChoiceChip(
                          label: Text(SpotFormatters.priceTier(tier)),
                          labelStyle: _chipLabel(
                            context,
                            selected: _priceTier == tier,
                          ),
                          selected: _priceTier == tier,
                          onSelected: (_) => setState(() => _priceTier = tier),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.pagePadding,
                12,
                AppConstants.pagePadding,
                12,
              ),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, AppConstants.minTapTarget),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppConstants.buttonRadius,
                            ),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: _apply,
                        child: const Text('Apply Filters'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
