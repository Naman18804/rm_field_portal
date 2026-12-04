import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/models/follow_up_task.dart';

/// Reusable status pill for customer badges, follow-up tags, and activity tags.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.tone,
  });

  factory StatusBadge.fromCustomerStatus(CustomerStatus status, {Key? key}) {
    final tone = switch (status) {
      CustomerStatus.hot => StatusTone.hot,
      CustomerStatus.verified => StatusTone.success,
      CustomerStatus.pendingKyc => StatusTone.pending,
      CustomerStatus.closed => StatusTone.neutral,
    };
    return StatusBadge(key: key, label: status.badgeLabel, tone: tone);
  }

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final (bgColor, fgColor) = switch (tone) {
      StatusTone.hot => (AppColors.primaryDarkTint, AppColors.primaryDark),
      StatusTone.success => (AppColors.successTint, AppColors.success),
      StatusTone.pending => (AppColors.pendingTint, AppColors.primaryBrand),
      StatusTone.alert => (AppColors.primaryDarkTint, AppColors.error),
      StatusTone.navy => (AppColors.secondaryNavyTint, AppColors.secondaryNavy),
      StatusTone.neutral => (AppColors.neutralTint, AppColors.textSecondary),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadii.chipAndBrand),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.badgeLabel.copyWith(color: fgColor),
      ),
    );
  }
}
