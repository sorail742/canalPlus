import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';
import '../theme/app_text_styles.dart';
import 'app_button.dart';

enum DialogType { info, warning, danger }

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final DialogType type;
  final VoidCallback onConfirm;
  final String confirmLabel;
  final String cancelLabel;

  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
    this.type = DialogType.info,
    this.confirmLabel = 'Confirmer',
    this.cancelLabel = 'Annuler',
  });

  @override
  Widget build(BuildContext context) {
    Color iconColor;
    Color iconBgColor;
    IconData iconData;

    switch (type) {
      case DialogType.info:
        iconColor = AppColors.info;
        iconBgColor = AppColors.infoLight;
        iconData = Icons.info_outline;
        break;
      case DialogType.warning:
        iconColor = AppColors.warning;
        iconBgColor = AppColors.warningLight;
        iconData = Icons.warning_amber_rounded;
        break;
      case DialogType.danger:
        iconColor = AppColors.error;
        iconBgColor = AppColors.errorLight;
        iconData = Icons.error_outline;
        break;
    }

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(iconData, color: iconColor, size: 32),
            ),
            const SizedBox(height: AppDimensions.lg),
            Text(
              title,
              style: AppTextStyles.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.sm),
            Text(
              message,
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.xl),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: cancelLabel,
                    variant: ButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: AppDimensions.md),
                Expanded(
                  child: AppButton(
                    label: confirmLabel,
                    variant: type == DialogType.danger
                        ? ButtonVariant.danger
                        : ButtonVariant.primary,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
