import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/hp_brand_header.dart';
import '../../../../core/widgets/hp_card.dart';
import '../../../../core/widgets/hp_dropdown_field.dart';
import '../../../../core/widgets/hp_primary_button.dart';
import '../../../../core/widgets/hp_segmented_toggle.dart';
import '../../../../core/widgets/hp_selectable_chip_group.dart';
import '../../../../core/widgets/hp_text_field.dart';
import '../../domain/entities/user_profile.dart';
import '../state/profile_controller.dart';
import '../widgets/proportion_guide_banner.dart';

/// Complete local editor for Personal Information, Optional Body Measurements,
/// Style Preferences, and Personal Development Goals.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _ageController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  late final TextEditingController _locationController;

  late final TextEditingController _shoulderController;
  late final TextEditingController _bustController;
  late final TextEditingController _waistController;
  late final TextEditingController _hipsController;

  late String _preferredLanguage;
  late MeasurementUnit _unit;
  late Set<String> _selectedStyles;
  late Set<String> _selectedGoals;
  late bool _showOptionalPhoto;

  bool _initialized = false;

  String _formatNumeric(double? value) {
    if (value == null) return '';
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;

    final profile = ProfileScope.of(context).profile;
    _fullNameController = TextEditingController(text: profile.fullName);
    _emailController = TextEditingController(text: profile.email);
    _ageController = TextEditingController(
      text: profile.age != null ? '${profile.age}' : '',
    );
    _heightController = TextEditingController(
      text: _formatNumeric(profile.height),
    );
    _weightController = TextEditingController(
      text: _formatNumeric(profile.weightKg),
    );
    _locationController = TextEditingController(text: profile.location ?? '');

    _shoulderController = TextEditingController(
      text: _formatNumeric(profile.measurements.shoulder),
    );
    _bustController = TextEditingController(
      text: _formatNumeric(profile.measurements.bust),
    );
    _waistController = TextEditingController(
      text: _formatNumeric(profile.measurements.waist),
    );
    _hipsController = TextEditingController(
      text: _formatNumeric(profile.measurements.hips),
    );

    _preferredLanguage = profile.preferredLanguage;
    _unit = profile.measurementUnit;
    _selectedStyles = Set<String>.from(profile.stylePreferences);
    _selectedGoals = Set<String>.from(profile.developmentGoals);
    _showOptionalPhoto = profile.showOptionalPhoto;

    for (final ctrl in [
      _shoulderController,
      _bustController,
      _waistController,
      _hipsController,
    ]) {
      ctrl.addListener(_onMeasurementChanged);
    }

    _initialized = true;
  }

  void _onMeasurementChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  int? _parseOptionalInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return int.tryParse(trimmed);
  }

  double? _parseOptionalDouble(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return double.tryParse(trimmed);
  }

  BodyMeasurements get _draftMeasurements => BodyMeasurements(
        shoulder: _parseOptionalDouble(_shoulderController.text),
        bust: _parseOptionalDouble(_bustController.text),
        waist: _parseOptionalDouble(_waistController.text),
        hips: _parseOptionalDouble(_hipsController.text),
      );

  void _handleUnitChanged(MeasurementUnit nextUnit) {
    if (nextUnit == _unit) return;
    final factor = nextUnit == MeasurementUnit.inches ? (1 / 2.54) : 2.54;

    void convertController(TextEditingController controller) {
      final parsed = _parseOptionalDouble(controller.text);
      if (parsed != null) {
        controller.text = (parsed * factor).toStringAsFixed(1);
      }
    }

    setState(() {
      convertController(_heightController);
      convertController(_shoulderController);
      convertController(_bustController);
      convertController(_waistController);
      convertController(_hipsController);
      _unit = nextUnit;
    });
  }

  void _toggleStyle(String style) {
    setState(() {
      if (_selectedStyles.contains(style)) {
        _selectedStyles.remove(style);
      } else {
        _selectedStyles.add(style);
      }
    });
  }

  void _toggleGoal(String goal) {
    setState(() {
      if (_selectedGoals.contains(goal)) {
        _selectedGoals.remove(goal);
      } else {
        _selectedGoals.add(goal);
      }
    });
  }

  Future<void> _handleSave() async {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!isFormValid) {
      return;
    }

    final controller = ProfileScope.of(context);
    final current = controller.profile;

    final ageVal = _parseOptionalInt(_ageController.text);
    final heightVal = _parseOptionalDouble(_heightController.text);
    final weightVal = _parseOptionalDouble(_weightController.text);
    final locationVal = _locationController.text.trim();
    final orderedStyles = UserProfile.availableStylePreferences
        .where(_selectedStyles.contains)
        .toList();
    final orderedGoals = UserProfile.availableDevelopmentGoals
        .where(_selectedGoals.contains)
        .toList();

    final updated = current.copyWith(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      age: ageVal,
      clearAge: ageVal == null,
      height: heightVal,
      clearHeight: heightVal == null,
      weightKg: weightVal,
      clearWeight: weightVal == null,
      location: locationVal.isEmpty ? null : locationVal,
      clearLocation: locationVal.isEmpty,
      preferredLanguage: _preferredLanguage,
      measurementUnit: _unit,
      measurements: _draftMeasurements,
      stylePreferences: orderedStyles,
      developmentGoals: orderedGoals,
      showOptionalPhoto: _showOptionalPhoto,
    );

    await controller.updateProfile(updated);

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Profile & style preferences saved locally.'),
          behavior: SnackBarBehavior.floating,
        ),
      );

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _locationController.dispose();
    _shoulderController.dispose();
    _bustController.dispose();
    _waistController.dispose();
    _hipsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isInches = _unit == MeasurementUnit.inches;
    final unitShort = _unit.shortLabel;
    final proportionGuide = _draftMeasurements.computeStylingGuide();

    return Scaffold(
      body: SafeArea(
        child: Responsive.constrainBody(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.xl,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const HpBrandHeader(showBackButton: true),
                  const SizedBox(height: AppSpacing.xl),

                  Text(
                    'Personal Profile',
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Customize your profile, optional styling measurements, wardrobe aesthetic, and personal goals. All details remain private on your device.',
                    style: theme.textTheme.bodyMedium,
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // 1. Personal Information
                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '1. Personal Information',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpTextField(
                          label: 'Full name',
                          hintText: 'Enter your full name',
                          prefixIcon: Icons.person_outline,
                          controller: _fullNameController,
                          validator: Validators.fullName,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpTextField(
                          label: 'Email',
                          hintText: 'you@example.com',
                          prefixIcon: Icons.mail_outline,
                          controller: _emailController,
                          validator: Validators.optionalEmail,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: HpTextField(
                                label: 'Age (optional)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.cake_outlined,
                                controller: _ageController,
                                validator: Validators.optionalAge,
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: HpTextField(
                                label: 'Height ($unitShort)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.height,
                                controller: _heightController,
                                validator: (v) => Validators.optionalHeight(
                                  v,
                                  isInches: isInches,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpTextField(
                          label: 'Weight in kg (optional)',
                          hintText: UserProfile.notProvidedLabel,
                          prefixIcon: Icons.monitor_weight_outlined,
                          controller: _weightController,
                          validator: Validators.optionalWeight,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Optional & kept private — never used for body proportion guides.',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpTextField(
                          label: 'Location (optional)',
                          hintText: UserProfile.notProvidedLabel,
                          prefixIcon: Icons.location_on_outlined,
                          controller: _locationController,
                          validator: Validators.optionalLocation,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpDropdownField<String>(
                          label: 'Preferred language',
                          value: _preferredLanguage,
                          prefixIcon: Icons.translate_outlined,
                          items: UserProfile.availableLanguages
                              .map(
                                (lang) => DropdownMenuItem<String>(
                                  value: lang,
                                  child: Text(lang),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _preferredLanguage = value);
                            }
                          },
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const Divider(),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Display profile photo (optional)',
                            style: theme.textTheme.labelLarge,
                          ),
                          subtitle: Text(
                            'Turn off to use your monogram instead.',
                            style: theme.textTheme.bodyMedium,
                          ),
                          value: _showOptionalPhoto,
                          onChanged: (val) =>
                              setState(() => _showOptionalPhoto = val),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // 2. Body Measurements (Optional)
                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            Text(
                              '2. Body Measurements (Optional)',
                              style: theme.textTheme.titleMedium,
                            ),
                            HpSegmentedToggle<MeasurementUnit>(
                              options: MeasurementUnit.values,
                              selectedValue: _unit,
                              labelBuilder: (u) => u.label,
                              onChanged: _handleUnitChanged,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Completely optional and never pre-filled. Used only as an approximate garment-fit and styling proportion guide — never a medical or attractiveness assessment.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: HpTextField(
                                label: 'Shoulder ($unitShort)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.straighten,
                                controller: _shoulderController,
                                validator: (v) =>
                                    Validators.optionalMeasurement(
                                  v,
                                  fieldName: 'shoulder',
                                  isInches: isInches,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: HpTextField(
                                label: 'Bust ($unitShort)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.straighten,
                                controller: _bustController,
                                validator: (v) =>
                                    Validators.optionalMeasurement(
                                  v,
                                  fieldName: 'bust',
                                  isInches: isInches,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: HpTextField(
                                label: 'Waist ($unitShort)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.straighten,
                                controller: _waistController,
                                validator: (v) =>
                                    Validators.optionalMeasurement(
                                  v,
                                  fieldName: 'waist',
                                  isInches: isInches,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: HpTextField(
                                label: 'Hips ($unitShort)',
                                hintText: UserProfile.notProvidedLabel,
                                prefixIcon: Icons.straighten,
                                controller: _hipsController,
                                validator: (v) =>
                                    Validators.optionalMeasurement(
                                  v,
                                  fieldName: 'hips',
                                  isInches: isInches,
                                ),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                textInputAction: TextInputAction.done,
                              ),
                            ),
                          ],
                        ),
                        if (proportionGuide != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          ProportionGuideBanner(guide: proportionGuide),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // 3. Style Preferences
                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '3. Style Preferences',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Select all wardrobe styles you enjoy wearing.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpSelectableChipGroup(
                          options: UserProfile.availableStylePreferences,
                          selectedValues: _selectedStyles,
                          onToggle: _toggleStyle,
                          showCheckmark: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // 4. Personal Development Goals
                  HpCard(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '4. Personal Development Goals',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Choose every presence area you want to refine.',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        HpSelectableChipGroup(
                          options: UserProfile.availableDevelopmentGoals,
                          selectedValues: _selectedGoals,
                          onToggle: _toggleGoal,
                          showCheckmark: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  HpPrimaryButton(
                    label: 'Save Profile',
                    onPressed: _handleSave,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
