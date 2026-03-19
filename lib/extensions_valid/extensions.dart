extension EmailValidator on String {
  /// Validates if the string is a valid email address using a robust regex pattern.
  bool isValidEmail() {
    // This regex pattern covers most valid email formats according to standards.
    final bool emailValid = RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))s*$',
    ).hasMatch(this);
    return emailValid;
  }
}

extension PasswordValidator on String {
  bool isValidPassword() {
    // Regex for:
    // Minimum 8 characters in total (?=.{8,})
    // At least one uppercase letter (?=.*[A-Z])
    // At least one lowercase letter (?=.*[a-z])
    // At least one digit (?=.*[0-9])
    // At least one special character (?=.*[!@#\$&*~])
    final passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#\$&*~]).{8,}$',
    );

    return passwordRegex.hasMatch(this);
  }
}
