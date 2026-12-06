import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/models/mock_portal_data.dart';
import 'package:rm_field_portal/screens/customer_detail_screen.dart';

void main() {
  for (final size in [const Size(360, 640), const Size(412, 915)]) {
    testWidgets(
      'CustomerDetailScreen renders hero, tabs, and sticky bar without overflow on ${size.width.toInt()}x${size.height.toInt()}',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));

        final customer = MockPortalData.customers.first;

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: CustomerDetailScreen(customer: customer),
          ),
        );

        expect(find.text('Customer Profile'), findsOneWidget);
        expect(find.text(customer.name), findsOneWidget);
        expect(find.text('CIF: ${customer.cif}'), findsOneWidget);
        expect(find.text('Call'), findsOneWidget);
        expect(find.text('Email'), findsNWidgets(2));
        expect(find.text(customer.email), findsOneWidget);
        expect(find.text('Contact & KYC Details'), findsOneWidget);
        expect(find.text('Log Visit'), findsOneWidget);
        expect(find.text('Update Status'), findsOneWidget);

        await tester.drag(find.byType(NestedScrollView), const Offset(0, -250));
        await tester.pumpAndSettle();
        expect(find.text('Product Portfolio'), findsOneWidget);

        await tester.tap(find.text('Activity Log'));
        await tester.pumpAndSettle();

        expect(find.text(customer.activityLogs.first.title), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
