import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rm_field_portal/core/theme/app_theme.dart';
import 'package:rm_field_portal/screens/dashboard_screen.dart';
import 'package:rm_field_portal/screens/login_screen.dart';

void main() {
  for (final size in [const Size(360, 640), const Size(412, 915)]) {
    testWidgets(
      'LoginScreen toggles password visibility, avoids overflow with keyboard open, and navigates on ${size.width.toInt()}x${size.height.toInt()}',
      (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: const MediaQuery(
              data: MediaQueryData(
                viewInsets: EdgeInsets.only(bottom: 300),
              ),
              child: LoginScreen(),
            ),
          ),
        );

        expect(find.text('RM Field Portal'), findsOneWidget);
        expect(find.text('Sign in to manage daily customer visits'), findsOneWidget);
        expect(find.text('Employee ID'), findsOneWidget);
        expect(find.text('Password'), findsOneWidget);
        expect(find.text('Keep me signed in'), findsOneWidget);
        expect(find.text('Forgot Password?'), findsOneWidget);
        expect(find.text('Internal Use Only • v1.0.0'), findsOneWidget);

        final passwordField = find.widgetWithText(TextFormField, 'Password');
        final editableBefore = tester.widget<EditableText>(
          find.descendant(
            of: passwordField,
            matching: find.byType(EditableText),
          ),
        );
        expect(editableBefore.obscureText, isTrue);

        await tester.tap(find.byIcon(Icons.visibility_outlined));
        await tester.pump();

        final editableAfter = tester.widget<EditableText>(
          find.descendant(
            of: passwordField,
            matching: find.byType(EditableText),
          ),
        );
        expect(editableAfter.obscureText, isFalse);

        await tester.ensureVisible(find.text('Sign In'));
        await tester.tap(find.text('Sign In'));
        await tester.pumpAndSettle();

        expect(find.byType(DashboardScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
