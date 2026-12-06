import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/mock_portal_data.dart';
import 'package:rm_field_portal/screens/customer_list_screen.dart';
import 'package:rm_field_portal/widgets/follow_up_card.dart';
import 'package:rm_field_portal/widgets/kpi_card.dart';
import 'package:rm_field_portal/widgets/quick_action_tile.dart';
import 'package:rm_field_portal/widgets/section_header.dart';

/// Screen 2: Executive Dashboard with overlapping KPI strip, quick actions, and follow-ups.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _openCustomerList(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CustomerListScreen(),
      ),
    );
  }

  void _showStaticMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final headerTotalHeight = AppSpacing.appBarHeaderHeight + topInset;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                _CustomDashboardHeader(
                  height: headerTotalHeight,
                  topInset: topInset,
                  onNotificationTap: () => _showStaticMessage(
                    context,
                    '3 unread follow-up alerts for today',
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: headerTotalHeight - AppSpacing.kpiOverlapOffset,
                    left: AppSpacing.md,
                    right: AppSpacing.md,
                  ),
                  child: const Row(
                    children: [
                      Expanded(
                        child: KpiCard(
                          value: MockPortalData.assignedLeadsCount,
                          label: 'Assigned Leads',
                          valueStyle: AppTextStyles.kpiValueNavy,
                        ),
                      ),
                      SizedBox(width: AppSpacing.s12),
                      Expanded(
                        child: KpiCard(
                          value: MockPortalData.monthlyTargetValue,
                          label: 'Monthly Target',
                          valueStyle: AppTextStyles.kpiValueSuccess,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quick Actions', style: AppTextStyles.h2),
                  const SizedBox(height: AppSpacing.s12),
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.person_add_alt_1_outlined,
                          label: 'New Lead',
                          iconColor: AppColors.primaryBrand,
                          tintColor: AppColors.primaryBrandTint,
                          onTap: () => _showStaticMessage(
                            context,
                            'New Lead form is available in Stage 2',
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.fact_check_outlined,
                          label: 'Visit Log',
                          iconColor: AppColors.secondaryNavy,
                          tintColor: AppColors.secondaryNavyTint,
                          onTap: () => _openCustomerList(context),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s12),
                      Expanded(
                        child: QuickActionTile(
                          icon: Icons.calculate_outlined,
                          label: 'EMI Calc',
                          iconColor: AppColors.success,
                          tintColor: AppColors.successTint,
                          onTap: () => _showStaticMessage(
                            context,
                            'EMI Calculator shortcut selected',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: "Today's Follow-ups",
                    actionLabel: 'View All',
                    onActionTap: () => _openCustomerList(context),
                  ),
                  const SizedBox(height: AppSpacing.s12),
                  ...MockPortalData.todayFollowUps.map(
                    (task) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s12),
                      child: FollowUpCard(
                        task: task,
                        onTap: () => _openCustomerList(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            _openCustomerList(context);
          } else if (index == 2) {
            _showStaticMessage(
              context,
              'Signed in as ${MockPortalData.rmName} (EMP10429)',
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people),
            label: 'Customers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _CustomDashboardHeader extends StatelessWidget {
  const _CustomDashboardHeader({
    required this.height,
    required this.topInset,
    required this.onNotificationTap,
  });

  final double height;
  final double topInset;
  final VoidCallback onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      color: AppColors.secondaryNavy,
      padding: EdgeInsets.only(
        top: topInset + AppSpacing.md,
        left: AppSpacing.md,
        right: AppSpacing.md,
        bottom: AppSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppSpacing.avatarMd,
            height: AppSpacing.avatarMd,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryBrand,
              border: Border.all(
                color: AppColors.white,
                width: AppSpacing.avatarBorderWidth,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              MockPortalData.rmInitials,
              style: AppTextStyles.buttonPrimary,
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning,',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.captionOnDark,
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  MockPortalData.rmName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.h2OnDark,
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: 'Notifications',
                onPressed: onNotificationTap,
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.white,
                ),
              ),
              Positioned(
                top: AppSpacing.s12,
                right: AppSpacing.s12,
                child: Container(
                  width: AppSpacing.notificationDotSize,
                  height: AppSpacing.notificationDotSize,
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.secondaryNavy,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
