/// form field validator helpers mixin
mixin ValidationMixin {
  /// validate standard email address format
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// validate optional email address format (allows empty)
  String? validateOptionalEmail(String? value) {
    final String trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return null;
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// validate Bangladesh 11-digit mobile phone number format
  String? validatePhone(String? value) {
    final String trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Phone number is required';
    }
    final phoneRegExp = RegExp(r'^01[3-9]\d{8}$');
    if (!phoneRegExp.hasMatch(trimmed)) {
      return 'Enter a valid 11-digit phone number (e.g. 01XXXXXXXXX)';
    }
    return null;
  }

  /// validate standard password complexity rules
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
}
