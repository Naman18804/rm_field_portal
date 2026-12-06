import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';

/// Reusable Quick Action tile with a tinted icon box and centered caption.
class QuickActionTile extends StatelessWidget {
  const QuickActionTile({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor = AppColors.secondaryNavy,
    this.tintColor,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color iconColor;
  final Color? tintColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.s12),
                decoration: BoxDecoration(
                  color: tintColor ?? AppColors.secondaryNavyTint,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                ),
                child: Icon(icon, color: iconColor, size: AppSpacing.lg),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
