import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/activity_log_item.dart';
import 'package:rm_field_portal/models/follow_up_task.dart';
import 'package:rm_field_portal/widgets/status_badge.dart';

/// Reusable vertical timeline entry for customer activity history.
class ActivityTimelineItem extends StatelessWidget {
  const ActivityTimelineItem({
    super.key,
    required this.item,
    required this.isLast,
  });

  final ActivityLogItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final dotColor = switch (item.tone) {
      StatusTone.hot => AppColors.primaryDark,
      StatusTone.success => AppColors.success,
      StatusTone.pending => AppColors.pending,
      StatusTone.alert => AppColors.error,
      StatusTone.navy => AppColors.secondaryNavy,
      StatusTone.neutral => AppColors.textSecondary,
    };

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: AppSpacing.lg,
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.xs),
                Container(
                  width: AppSpacing.timelineDotSize,
                  height: AppSpacing.timelineDotSize,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.surface,
                      width: AppSpacing.avatarBorderWidth,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: AppSpacing.timelineConnectorWidth,
                      color: AppColors.divider,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppSpacing.md,
              ),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.dateStamp,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.caption,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        StatusBadge(
                          label: item.statusLabel,
                          tone: item.tone,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      item.title,
                      style: AppTextStyles.bodyStrong,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      item.summary,
                      style: AppTextStyles.bodySecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
