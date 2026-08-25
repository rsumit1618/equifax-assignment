extension StringExtensions on String {
  bool get isValidEmail {
    final trimmed = trim();
    if (trimmed.length > 50) return false;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(trimmed);
  }

  bool get isValidPhone {
    final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
    return phoneRegex.hasMatch(trim().replaceAll(' ', ''));
  }

  bool get isValidOptionalPhone {
    final trimmed = trim();
    if (trimmed.isEmpty) return true;
    return isValidPhone;
  }

  /// Validates name field: > 2 chars, max 50 chars, letters & single spaces only
  String? validateName(String fieldName) {
    final str = this;
    final trimmed = str.trim();
    if (trimmed.isEmpty) {
      return '$fieldName is required';
    }
    if (trimmed.length <= 2) {
      return '$fieldName must be more than 2 characters';
    }
    if (str.length > 50) {
      return '$fieldName cannot exceed 50 characters';
    }
    if (str.contains('  ')) {
      return '$fieldName cannot contain multiple consecutive spaces';
    }
    final nameRegex = RegExp(r'^[A-Za-z]+( [A-Za-z]+)*$');
    if (!nameRegex.hasMatch(trimmed)) {
      return '$fieldName must contain only letters and single spaces';
    }
    return null;
  }

  /// Validates email field with 50 char limit and email pattern
  String? validateEmail() {
    final str = trim();
    if (str.isEmpty) {
      return 'Email address is required';
    }
    if (str.length > 50) {
      return 'Email address cannot exceed 50 characters';
    }
    if (!isValidEmail) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates login ID or email: numeric MUST be exactly 6 digits, otherwise validate email format only.
  String? validateLoginIdOrEmail() {
    final str = trim();
    if (str.isEmpty) {
      return 'Please enter 6-digit User ID or Email';
    }
    final isNumeric = RegExp(r'^[0-9]+$').hasMatch(str);
    if (isNumeric) {
      if (str.length != 6) return 'Numeric User ID must be exactly 6 digits';
      return null;
    }
    if (!isValidEmail) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates mobile number: digits only, strictly 10 digits fixed
  String? validateMobileNumber(String label, {bool isRequired = true}) {
    final str = trim();
    if (str.isEmpty) {
      if (isRequired) {
        return '$label is required';
      }
      return null;
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(str)) {
      return '$label must contain digits only';
    }
    if (str.length != 10) {
      return '$label must be exactly 10 digits';
    }
    return null;
  }

  bool get isNotNullOrEmpty {
    return trim().isNotEmpty;
  }
}
