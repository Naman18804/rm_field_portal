import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/models/mock_portal_data.dart';
import 'package:rm_field_portal/screens/customer_detail_screen.dart';
import 'package:rm_field_portal/screens/customer_list_screen.dart';

void main() {
  for (final size in [const Size(360, 640), const Size(412, 915)]) {
    testWidgets(
      'CustomerListScreen renders search, chips, 6+ customers, and navigates to detail on ${size.width.toInt()}x${size.height.toInt()}',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: const CustomerListScreen(),
          ),
        );

        expect(find.text('Customer Directory'), findsOneWidget);
        expect(find.text('All (14)'), findsOneWidget);
        expect(find.text('Hot Leads (5)'), findsOneWidget);
        expect(find.text('Pending KYC (4)'), findsOneWidget);
        expect(find.text('Closed (5)'), findsOneWidget);
        expect(find.text(MockPortalData.customers.first.name), findsOneWidget);

        await tester.tap(find.text('Hot Leads (5)'));
        await tester.pumpAndSettle();
        expect(find.text('Rohan Kulkarni'), findsNothing);

        await tester.tap(find.text('All (14)'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), '88492014');
        await tester.pumpAndSettle();
        expect(find.text('Vikramaditya Mehta'), findsOneWidget);

        await tester.tap(find.text('View Details >'));
        await tester.pumpAndSettle();
        expect(find.byType(CustomerDetailScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
