import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class SpotImage extends StatelessWidget {
  const SpotImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String url;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        gaplessPlayback: true,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return _Placeholder(
            child: SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.primary.withValues(alpha: 0.4),
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => const _Placeholder(
          child: Icon(Icons.place_outlined, color: AppColors.muted, size: 30),
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.chipBackground,
      alignment: Alignment.center,
      child: child,
    );
  }
}
