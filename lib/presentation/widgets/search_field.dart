import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/filter_providers.dart';

class SearchField extends ConsumerStatefulWidget {
  const SearchField({super.key, required this.onOpenFilters});

  final VoidCallback onOpenFilters;

  @override
  ConsumerState<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: ref.read(filterProvider).query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchQueryProvider);
    final activeCount = ref.watch(activeFilterCountProvider);

    if (_controller.text != query) {
      _controller.value = TextEditingValue(
        text: query,
        selection: TextSelection.collapsed(offset: query.length),
      );
    }

    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onChanged: (value) =>
                ref.read(filterProvider.notifier).setQuery(value),
            decoration: InputDecoration(
              hintText: 'Search cafes, libraries, places...',
              prefixIcon: const Icon(Icons.search, color: AppColors.muted),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close, size: 20),
                      color: AppColors.muted,
                      onPressed: () =>
                          ref.read(filterProvider.notifier).clearQuery(),
                    ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.itemSpacingSmall),
        _FilterButton(
          activeCount: activeCount,
          onPressed: widget.onOpenFilters,
        ),
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.activeCount, required this.onPressed});

  final int activeCount;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final hasActive = activeCount > 0;
    return Material(
      color: hasActive ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(AppConstants.inputRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Tooltip(
          message: 'Open filters',
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.inputRadius),
              border: Border.all(
                color: hasActive ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.tune_rounded,
                  color: hasActive ? AppColors.surface : AppColors.ink,
                ),
                if (hasActive)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$activeCount',
                        style: const TextStyle(
                          fontSize: 10,
                          height: 1,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
