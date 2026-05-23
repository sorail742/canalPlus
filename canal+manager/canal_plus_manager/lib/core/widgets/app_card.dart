import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? borderColor;
  final Gradient? gradient;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.borderColor,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final cardContent = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? AppColors.surfaceCard : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 1)
            : Border.all(color: AppColors.border.withOpacity(0.5), width: 1),
        boxShadow: gradient == null ? AppDimensions.shadowCard : null,
      ),
      child: child,
    );

    if (onTap == null) {
      return cardContent;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        splashColor: AppColors.canalRed.withOpacity(0.1),
        highlightColor: AppColors.canalRed.withOpacity(0.05),
        child: cardContent,
      ),
    );
  }
}
