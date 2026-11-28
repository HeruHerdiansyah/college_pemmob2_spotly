import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.background = AppColors.surface,
    this.size = 20,
    this.transparent = false,
  });

  final bool isFavorite;
  final VoidCallback onPressed;
  final Color background;
  final double size;
  final bool transparent;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: transparent ? Colors.transparent : background,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Tooltip(
          message: isFavorite ? 'Remove from favorites' : 'Add to favorites',
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              size: size,
              color: isFavorite ? AppColors.accent : AppColors.muted,
              semanticLabel: isFavorite ? 'Favorited' : 'Not favorited',
            ),
          ),
        ),
      ),
    );
  }
}
