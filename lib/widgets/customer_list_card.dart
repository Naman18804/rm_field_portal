import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/widgets/status_badge.dart';

/// Reusable customer directory card displaying avatar, segment, badge, and actions.
class CustomerListCard extends StatelessWidget {
  const CustomerListCard({
    super.key,
    required this.customer,
    required this.onTap,
  });

  final Customer customer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: AppSpacing.avatarSm / 2,
                    backgroundColor: AppColors.secondaryNavyTint,
                    child: Text(
                      customer.initials,
                      style: AppTextStyles.avatarInitialsNavy,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          customer.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.customerName,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          customer.segment,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusBadge.fromCustomerStatus(customer.status),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                child: Divider(
                  height: AppSpacing.dividerThickness,
                  thickness: AppSpacing.dividerThickness,
                  color: AppColors.divider,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            customer.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.caption,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.phone_outlined,
                        size: 16,
                        color: AppColors.primaryBrand,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'View Details >',
                        style: AppTextStyles.link,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
