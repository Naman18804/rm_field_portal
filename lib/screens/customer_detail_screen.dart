import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/widgets/activity_timeline_item.dart';
import 'package:rm_field_portal/widgets/key_value_row.dart';
import 'package:rm_field_portal/widgets/status_badge.dart';

/// Screen 4: Customer Profile overview, contact/KYC details, and activity timeline.
class CustomerDetailScreen extends StatelessWidget {
  const CustomerDetailScreen({
    super.key,
    required this.customer,
  });

  final Customer customer;

  void _showActionFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message)),
      );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Customer Profile'),
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(
              child: _ProfileHeroCard(
                customer: customer,
                onCallTap: () =>
                    _showActionFeedback(context, 'Calling ${customer.mobile}'),
                onEmailTap: () =>
                    _showActionFeedback(context, 'Emailing ${customer.email}'),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _PinnedTabBarDelegate(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(
                      top: BorderSide(color: AppColors.divider),
                      bottom: BorderSide(color: AppColors.divider),
                    ),
                  ),
                  child: const TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorWeight: 3,
                    tabs: [
                      Tab(text: 'Overview'),
                      Tab(text: 'Activity Log'),
                    ],
                  ),
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _OverviewTab(customer: customer),
              _ActivityLogTab(customer: customer),
            ],
          ),
        ),
        bottomNavigationBar: _StickyBottomActionBar(
          onLogVisit: () => _showActionFeedback(
            context,
            'Visit log opened for ${customer.name}',
          ),
          onUpdateStatus: () => _showActionFeedback(
            context,
            'Status update opened for ${customer.name}',
          ),
        ),
      ),
    );
  }
}

class _ProfileHeroCard extends StatelessWidget {
  const _ProfileHeroCard({
    required this.customer,
    required this.onCallTap,
    required this.onEmailTap,
  });

  final Customer customer;
  final VoidCallback onCallTap;
  final VoidCallback onEmailTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: AppSpacing.avatarLg / 2,
            backgroundColor: AppColors.secondaryNavyTint,
            child: Text(
              customer.initials,
              style: AppTextStyles.avatarInitialsLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          Text(
            customer.name,
            textAlign: TextAlign.center,
            style: AppTextStyles.h1,
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'CIF: ${customer.cif}',
                style: AppTextStyles.caption,
              ),
              StatusBadge.fromCustomerStatus(customer.status),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCallTap,
                  icon: const Icon(Icons.phone_outlined, size: 18),
                  label: const Text('Call'),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onEmailTap,
                  icon: const Icon(Icons.email_outlined, size: 18),
                  label: const Text('Email'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _DetailGroupCard(
          title: 'Contact & KYC Details',
          children: [
            KeyValueRow(label: 'Mobile', value: customer.mobile),
            KeyValueRow(label: 'Email', value: customer.email),
            KeyValueRow(
              label: 'PAN Status',
              value: customer.panStatus,
              valueColor: customer.status == CustomerStatus.pendingKyc
                  ? AppColors.primaryBrand
                  : AppColors.success,
              showDivider: false,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _DetailGroupCard(
          title: 'Product Portfolio',
          children: [
            KeyValueRow(
              label: 'Current Product',
              value: customer.currentProduct,
            ),
            KeyValueRow(
              label: 'Eligible Limit',
              value: customer.eligibleLimit,
              valueColor: AppColors.secondaryNavy,
              showDivider: false,
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailGroupCard extends StatelessWidget {
  const _DetailGroupCard({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.h2),
          const SizedBox(height: AppSpacing.xs),
          ...children,
        ],
      ),
    );
  }
}

class _ActivityLogTab extends StatelessWidget {
  const _ActivityLogTab({required this.customer});

  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: customer.activityLogs.length,
      itemBuilder: (context, index) {
        return ActivityTimelineItem(
          item: customer.activityLogs[index],
          isLast: index == customer.activityLogs.length - 1,
        );
      },
    );
  }
}

class _StickyBottomActionBar extends StatelessWidget {
  const _StickyBottomActionBar({
    required this.onLogVisit,
    required this.onUpdateStatus,
  });

  final VoidCallback onLogVisit;
  final VoidCallback onUpdateStatus;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.divider),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onLogVisit,
                  child: const Text('Log Visit'),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onUpdateStatus,
                  child: const Text('Update Status'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PinnedTabBarDelegate extends SliverPersistentHeaderDelegate {
  _PinnedTabBarDelegate({required this.child});

  final Widget child;
  static const double _height = 48.0;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _PinnedTabBarDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
