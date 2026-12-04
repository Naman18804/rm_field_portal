import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/main.dart';
import 'package:rm_field_portal/screens/customer_detail_screen.dart';
import 'package:rm_field_portal/screens/customer_list_screen.dart';
import 'package:rm_field_portal/screens/dashboard_screen.dart';
import 'package:rm_field_portal/screens/login_screen.dart';

void main() {
  testWidgets(
    'End-to-end 4-screen flow renders cleanly without overflow on 360x640',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const RmFieldPortalApp());
      expect(find.byType(LoginScreen), findsOneWidget);

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.byType(DashboardScreen), findsOneWidget);

      await tester.ensureVisible(find.text('View All'));
      await tester.tap(find.text('View All'));
      await tester.pumpAndSettle();
      expect(find.byType(CustomerListScreen), findsOneWidget);

      await tester.tap(find.text('View Details >').first);
      await tester.pumpAndSettle();
      expect(find.byType(CustomerDetailScreen), findsOneWidget);

      expect(tester.takeException(), isNull);
    },
  );
}
