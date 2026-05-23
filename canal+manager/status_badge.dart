import 'package:flutter/material.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_colors.dart';

enum StatusBadgeType { success, warning, error, info }

class StatusBadge extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? textColor;
  final StatusBadgeType? type;

  const StatusBadge({
    super.key,
    required this.label,
    this.backgroundColor,
    this.textColor,
    this.type,
  }) : assert(type != null || (backgroundColor != null && textColor != null));

  Color _getBgColor() {
    if (backgroundColor != null) return backgroundColor!;
    switch (type!) {
      case StatusBadgeType.success:
        return AppColors.successLight;
      case StatusBadgeType.warning:
        return AppColors.warningLight;
      case StatusBadgeType.error:
        return AppColors.errorLight;
      case StatusBadgeType.info:
        return AppColors.infoLight;
    }
  }

  Color _getTextColor() {
    if (textColor != null) return textColor!;
    switch (type!) {
      case StatusBadgeType.success:
        return AppColors.success;
      case StatusBadgeType.warning:
        return AppColors.warning;
      case StatusBadgeType.error:
        return AppColors.error;
      case StatusBadgeType.info:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bg = _getBgColor();
    final text = _getTextColor();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.sm + 2,
        vertical: AppDimensions.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      ),
      child: Text(label.toUpperCase(), style: AppTextStyles.status(text)),
    );
  }
}
