/// Reusable input validators for authentication and profile forms.
abstract final class Validators {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String? fullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your full name.';
    }
    if (trimmed.length < 2) {
      return 'Name must be at least 2 characters.';
    }
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your email address.';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? optionalEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? password(String? value) {
    final raw = value ?? '';
    if (raw.isEmpty) {
      return 'Please enter your password.';
    }
    if (raw.length < 8) {
      return 'Password must be at least 8 characters.';
    }
    return null;
  }

  static String? age(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your age.';
    }
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 13 || parsed > 110) {
      return 'Please enter an age between 13 and 110.';
    }
    return null;
  }

  static String? optionalAge(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 13 || parsed > 110) {
      return 'Please enter an age between 13 and 110.';
    }
    return null;
  }

  static String? height(String? value, {required bool isInches}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your height.';
    }
    final parsed = double.tryParse(trimmed);
    final minVal = isInches ? 39.0 : 100.0;
    final maxVal = isInches ? 95.0 : 240.0;
    final unit = isInches ? 'in' : 'cm';
    if (parsed == null || parsed < minVal || parsed > maxVal) {
      return 'Enter a valid height (${minVal.toInt()}–${maxVal.toInt()} $unit).';
    }
    return null;
  }

  static String? optionalHeight(String? value, {required bool isInches}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    final parsed = double.tryParse(trimmed);
    final minVal = isInches ? 39.0 : 100.0;
    final maxVal = isInches ? 95.0 : 240.0;
    final unit = isInches ? 'in' : 'cm';
    if (parsed == null || parsed < minVal || parsed > maxVal) {
      return 'Enter a valid height (${minVal.toInt()}–${maxVal.toInt()} $unit).';
    }
    return null;
  }

  static String? optionalWeight(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    final parsed = double.tryParse(trimmed);
    if (parsed == null || parsed < 25 || parsed > 300) {
      return 'Enter a valid weight (25–300 kg) or leave blank.';
    }
    return null;
  }

  static String? location(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your city or location.';
    }
    if (trimmed.length < 2) {
      return 'Location must be at least 2 characters.';
    }
    return null;
  }

  static String? optionalLocation(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    if (trimmed.length < 2) {
      return 'Location must be at least 2 characters.';
    }
    return null;
  }

  static String? optionalMeasurement(
    String? value, {
    required String fieldName,
    required bool isInches,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    final parsed = double.tryParse(trimmed);
    final minVal = isInches ? 10.0 : 25.0;
    final maxVal = isInches ? 80.0 : 200.0;
    final unit = isInches ? 'in' : 'cm';
    if (parsed == null || parsed < minVal || parsed > maxVal) {
      return 'Enter a valid $fieldName (${minVal.toInt()}–${maxVal.toInt()} $unit) or leave blank.';
    }
    return null;
  }
}
