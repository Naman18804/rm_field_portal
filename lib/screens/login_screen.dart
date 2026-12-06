import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/screens/dashboard_screen.dart';

/// Screen 1: Relationship Manager Login Screen with keyboard-safe scroll layout.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _keepSignedIn = false;

  @override
  void dispose() {
    _employeeIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const DashboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: AppSpacing.xl),
                        const _BrandHeader(),
                        const SizedBox(height: AppSpacing.lg),
                        TextFormField(
                          controller: _employeeIdController,
                          textInputAction: TextInputAction.next,
                          style: AppTextStyles.bodyPrimary,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(
                              Icons.badge_outlined,
                              color: AppColors.secondaryNavy,
                            ),
                            labelText: 'Employee ID',
                            hintText: 'e.g., EMP10429',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          style: AppTextStyles.bodyPrimary,
                          onFieldSubmitted: (_) => _handleSignIn(),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: AppColors.secondaryNavy,
                            ),
                            labelText: 'Password',
                            suffixIcon: IconButton(
                              tooltip: _obscurePassword
                                  ? 'Show password'
                                  : 'Hide password',
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s12),
                        _SessionOptionsRow(
                          keepSignedIn: _keepSignedIn,
                          onChanged: (value) {
                            setState(() => _keepSignedIn = value ?? false);
                          },
                          onForgotPassword: () {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Contact IT Helpdesk to reset Employee ID credentials',
                                  ),
                                ),
                              );
                          },
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        SizedBox(
                          height: AppSpacing.buttonHeight,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _handleSignIn,
                            child: const Text('Sign In'),
                          ),
                        ),
                        const Spacer(),
                        const Padding(
                          padding: EdgeInsets.only(
                            top: AppSpacing.lg,
                            bottom: AppSpacing.md,
                          ),
                          child: Text(
                            'Internal Use Only • v1.0.0',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.caption,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: AppSpacing.brandIconBox,
          height: AppSpacing.brandIconBox,
          decoration: BoxDecoration(
            color: AppColors.secondaryNavy,
            borderRadius: BorderRadius.circular(AppRadii.chipAndBrand),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.account_balance,
            color: AppColors.white,
            size: AppSpacing.xl,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const Text(
          'RM Field Portal',
          textAlign: TextAlign.center,
          style: AppTextStyles.h1,
        ),
        const SizedBox(height: AppSpacing.sm),
        const Text(
          'Sign in to manage daily customer visits',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySecondary,
        ),
      ],
    );
  }
}

class _SessionOptionsRow extends StatelessWidget {
  const _SessionOptionsRow({
    required this.keepSignedIn,
    required this.onChanged,
    required this.onForgotPassword,
  });

  final bool keepSignedIn;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => onChanged(!keepSignedIn),
            borderRadius: BorderRadius.circular(AppRadii.inputAndButton),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: keepSignedIn,
                  onChanged: onChanged,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: AppSpacing.xs),
                const Flexible(
                  child: Text(
                    'Keep me signed in',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        TextButton(
          onPressed: onForgotPassword,
          child: const Text('Forgot Password?'),
        ),
      ],
    );
  }
}
