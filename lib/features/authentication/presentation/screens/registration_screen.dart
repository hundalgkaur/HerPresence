import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../../../core/widgets/hp_text_field.dart';
import '../../../profile/presentation/state/profile_controller.dart';

/// 07 · Registration Screen — Faithfully implements Stitch `RegistrationScreen.html`
/// with full form validation, presence goal chips, and terms consent.
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  static const List<String> _presenceGoals = [
    'Style',
    'Posture',
    'Confidence',
    'Communication',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  String _selectedGoal = 'Style';
  bool _acceptedTerms = true;
  bool _showTermsError = false;

  Future<void> _handleCreateAccount() async {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    setState(() => _showTermsError = !_acceptedTerms);

    if (!isFormValid || !_acceptedTerms) {
      return;
    }

    final profileController = ProfileScope.maybeOf(context);
    if (profileController != null) {
      await profileController.registerUser(
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        primaryGoal: _selectedGoal,
      );
    }

    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.dashboard,
      (_) => false,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                  vertical: AppSpacing.xl,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - (AppSpacing.xl * 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: AppSpacing.xs),
                        child: HpBrandHeader(showBackButton: true),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Begin your practice',
                            style: theme.textTheme.headlineLarge,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Create your private profile to tailor your daily rituals.',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                HpTextField(
                                  label: 'Full name',
                                  hintText: 'Enter your full name',
                                  prefixIcon: Icons.person_outline,
                                  controller: _nameController,
                                  validator: Validators.fullName,
                                  keyboardType: TextInputType.name,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.name],
                                ),
                                const SizedBox(height: AppSpacing.md),
                                HpTextField(
                                  label: 'Email',
                                  hintText: 'you@example.com',
                                  prefixIcon: Icons.mail_outline,
                                  controller: _emailController,
                                  validator: Validators.email,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.email],
                                ),
                                const SizedBox(height: AppSpacing.md),
                                HpTextField(
                                  label: 'Password',
                                  hintText: 'At least 8 characters',
                                  prefixIcon: Icons.lock_outline,
                                  controller: _passwordController,
                                  validator: Validators.password,
                                  obscureText: _obscurePassword,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [
                                    AutofillHints.newPassword,
                                  ],
                                  onFieldSubmitted: (_) =>
                                      _handleCreateAccount(),
                                  suffixIcon: IconButton(
                                    tooltip: _obscurePassword
                                        ? 'Show password'
                                        : 'Hide password',
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 18,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    onPressed: () {
                                      setState(
                                        () => _obscurePassword =
                                            !_obscurePassword,
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.md),

                                // Primary Presence Goal (optional) Chips
                                RichText(
                                  text: TextSpan(
                                    text: 'Primary presence goal ',
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colorScheme.onSurface,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '(optional)',
                                        style: theme.textTheme.labelMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Wrap(
                                  spacing: AppSpacing.sm,
                                  runSpacing: AppSpacing.sm,
                                  children: _presenceGoals.map((goal) {
                                    final isSelected = _selectedGoal == goal;
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() => _selectedGoal = goal);
                                      },
                                      child: AnimatedContainer(
                                        duration:
                                            AppConstants.stateChangeDuration,
                                        curve: Curves.easeOut,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.lg,
                                          vertical: AppSpacing.sm,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? colorScheme.primary
                                              : colorScheme.surfaceContainerLow,
                                          borderRadius: AppRadii.pill,
                                          border: Border.all(
                                            color: isSelected
                                                ? colorScheme.primary
                                                : colorScheme.outlineVariant,
                                            width: 1,
                                          ),
                                        ),
                                        child: Text(
                                          goal,
                                          style: theme.textTheme.labelMedium
                                              ?.copyWith(
                                            color: isSelected
                                                ? colorScheme.onPrimary
                                                : colorScheme.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: AppSpacing.md),

                                // Terms Agreement
                                InkWell(
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.sm),
                                  onTap: () {
                                    setState(() {
                                      _acceptedTerms = !_acceptedTerms;
                                      if (_acceptedTerms) {
                                        _showTermsError = false;
                                      }
                                    });
                                  },
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: Checkbox(
                                          value: _acceptedTerms,
                                          onChanged: (value) {
                                            setState(() {
                                              _acceptedTerms = value ?? false;
                                              if (_acceptedTerms) {
                                                _showTermsError = false;
                                              }
                                            });
                                          },
                                          activeColor: colorScheme.primary,
                                          shape: const CircleBorder(),
                                          side: BorderSide(
                                            color: _showTermsError
                                                ? colorScheme.error
                                                : colorScheme.outlineVariant,
                                            width: 1.2,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.sm),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: theme.textTheme.bodyMedium,
                                            children: [
                                              const TextSpan(
                                                text: 'I agree to the ',
                                              ),
                                              TextSpan(
                                                text: 'Terms of Service',
                                                style: theme
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color: colorScheme.primary,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      colorScheme.primary,
                                                ),
                                              ),
                                              const TextSpan(text: ' and '),
                                              TextSpan(
                                                text: 'Privacy Policy',
                                                style: theme
                                                    .textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color: colorScheme.primary,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      colorScheme.primary,
                                                ),
                                              ),
                                              const TextSpan(text: '.'),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (_showTermsError) ...[
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    'Please accept the Terms of Service and Privacy Policy to continue.',
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      color: colorScheme.error,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: AppSpacing.lg),
                                HpPrimaryButton(
                                  label: 'Create Account',
                                  onPressed: _handleCreateAccount,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'Already a member? ',
                              style: theme.textTheme.bodyMedium,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pushReplacementNamed(
                                  AppRoutes.login,
                                );
                              },
                              child: Text(
                                'Sign In',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colorScheme.primary,
                                  decoration: TextDecoration.underline,
                                  decorationColor: colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
