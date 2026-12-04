import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/screens/customer_list_screen.dart';
import 'package:rm_field_portal/screens/dashboard_screen.dart';

void main() {
  for (final size in [const Size(360, 640), const Size(412, 915)]) {
    testWidgets(
      'DashboardScreen renders header, KPI cards, quick actions, follow-ups, and navigates to CustomerListScreen on ${size.width.toInt()}x${size.height.toInt()}',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: const DashboardScreen(),
          ),
        );

        expect(find.text('Good Morning,'), findsOneWidget);
        expect(find.text('Rahul Sharma'), findsOneWidget);
        expect(find.text('14'), findsOneWidget);
        expect(find.text('Assigned Leads'), findsOneWidget);
        expect(find.text('₹18.5L'), findsOneWidget);
        expect(find.text('Monthly Target'), findsOneWidget);
        expect(find.text('Quick Actions'), findsOneWidget);
        expect(find.text('New Lead'), findsOneWidget);
        expect(find.text('Visit Log'), findsOneWidget);
        expect(find.text('EMI Calc'), findsOneWidget);
        expect(find.text("Today's Follow-ups"), findsOneWidget);
        expect(find.text('View All'), findsOneWidget);
        expect(find.text('Home'), findsOneWidget);
        expect(find.text('Customers'), findsOneWidget);
        expect(find.text('Profile'), findsOneWidget);

        await tester.ensureVisible(find.text('View All'));
        await tester.tap(find.text('View All'));
        await tester.pumpAndSettle();

        expect(find.byType(CustomerListScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
