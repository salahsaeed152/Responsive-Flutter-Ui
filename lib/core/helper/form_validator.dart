class FormValidators {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters long.';
    }
    return null;
  }

  static String? validatePhone(String? value, [String? phoneCode]) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }
    if (value.length < 9) {
      return 'Enter a valid phone number.';
    }
    // final phoneRegExp = RegExp(r'^\d{10,15}$');
    // if (!phoneRegExp.hasMatch(value)) {
    //   return 'Enter a valid phone number.';
    // }
    if (phoneCode == null || phoneCode.isEmpty) {
      return 'Choose phone country code required';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }
    final emailRegExp = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegExp.hasMatch(value)) {
      return 'Enter a valid email address.';
    }
    return null;
  }
}
