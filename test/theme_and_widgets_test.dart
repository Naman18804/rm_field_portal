import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/models/mock_portal_data.dart';
import 'package:rm_field_portal/widgets/customer_list_card.dart';
import 'package:rm_field_portal/widgets/kpi_card.dart';
import 'package:rm_field_portal/widgets/status_badge.dart';

void main() {
  test('AppTheme uses centralized tokens and Mulish font family', () {
    final theme = AppTheme.lightTheme;
    expect(theme.scaffoldBackgroundColor, AppColors.scaffoldBackground);
    expect(theme.colorScheme.primary, AppColors.primaryBrand);
    expect(theme.colorScheme.secondary, AppColors.secondaryNavy);
    expect(theme.textTheme.headlineMedium?.fontFamily, AppTextStyles.fontFamily);
  });

  test('MockPortalData contains 14 distinct customers matching filter counts and 3 activity logs each', () {
    expect(MockPortalData.customers.length, 14);
    expect(MockPortalData.todayFollowUps.length, 3);
    expect(
      MockPortalData.customers.where((c) => c.status == CustomerStatus.hot).length,
      5,
    );
    expect(
      MockPortalData.customers
          .where((c) => c.status == CustomerStatus.pendingKyc)
          .length,
      4,
    );
    expect(
      MockPortalData.customers
          .where((c) => c.status == CustomerStatus.closed)
          .length,
      5,
    );
    expect(
      MockPortalData.customers.map((c) => c.cif).toSet().length,
      14,
    );
    for (final customer in MockPortalData.customers) {
      expect(customer.initials, isNotEmpty);
      expect(customer.activityLogs.length, 3);
    }
  });

  testWidgets('Reusable KpiCard, StatusBadge, and CustomerListCard render cleanly', (
    tester,
  ) async {
    var tapped = false;
    final sampleCustomer = MockPortalData.customers.first;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: Column(
            children: [
              const KpiCard(
                value: '14',
                label: 'Assigned Leads',
                valueStyle: AppTextStyles.kpiValueNavy,
              ),
              StatusBadge.fromCustomerStatus(CustomerStatus.hot),
              CustomerListCard(
                customer: sampleCustomer,
                onTap: () => tapped = true,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('14'), findsOneWidget);
    expect(find.text('Assigned Leads'), findsOneWidget);
    expect(find.text('HOT'), findsNWidgets(2));
    expect(find.text(sampleCustomer.name), findsOneWidget);
    expect(find.text('View Details >'), findsOneWidget);

    await tester.tap(find.text('View Details >'));
    expect(tapped, isTrue);
  });
}
