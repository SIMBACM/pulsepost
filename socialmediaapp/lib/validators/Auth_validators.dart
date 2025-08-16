String? validateFullName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter your full name";
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter your email";
  }
  final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
  if (!emailRegex.hasMatch(value.trim())) {
    return "Please enter a valid email address";
  }
  return null;
}

String? validatePhoneNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter your phone number";
  }

  final trimmedValue = value.trim();

  // Regex for: +<1-3 digit country code> <10-digit number>
  final phoneRegex = RegExp(r'^\+\d{1,3} \d{10}$');

  if (!phoneRegex.hasMatch(trimmedValue)) {
    return "Enter a valid phone number (e.g., +91 9876543210)";
  }

  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return "Please enter your password";
  }

  if (value.length < 6 || value.length > 8) {
    return "Password must be 6–8 characters long";
  }

  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return "Must contain at least one capital letter";
  }

  if (!RegExp(r'[&@#]').hasMatch(value)) {
    return "Must contain at least one special character: & @ #";
  }

  return null; 
}

String? validateConfirmPassword(String? value, String originalPassword) {
  if (value == null || value.isEmpty) {
    return "Please confirm your password";
  }

  if (value.length < 6 || value.length > 8) {
    return "Password must be 6 - 8 characters long";
  }

  if (!RegExp(r'[A-Z]').hasMatch(value)) {
    return "Must contain at least one capital letter";
  }

  if (!RegExp(r'[&@#]').hasMatch(value)) {
    return "Must contain at least one special character: & @ #";
  }

  if (value != originalPassword) {
    return "Passwords do not match";
  }

  return null; 
}


String? validateDOBAge(String? value) {
  if (value == null || value.isEmpty) {
    return "Please enter your Age or DOB";
  }

  final age = int.tryParse(value);
  if (age == null) {
    return "Age must be a number";
  }

  if (age < 16) {
    return "You must be at least 16 years old";
  }

  return null;
}

String? validateGender(String? value) {
  if (value == null || value.isEmpty) {
    return "Please enter your gender";
  }
  return null;
}

String? validateAddress(String? value) {
  if (value == null || value.isEmpty) {
    return "Please get the Location";
  }
  return null;
}

String? validateQualification(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter your qualification";
  }
  return null;
}

String? validateOccupation(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "Please enter your occupation";
  }
  return null;
}

String? validateInterest(String? value) {
  if (value == null || value.trim().isEmpty){
    return 'Please enter your interests';
  }
  return null;
}

String? validateReferralCode(String? value) {
  return null;
}

String? validateOTP(String? value) {
  if (value == null || value.isEmpty) {
    return 'Verify the phone number';
  } else if (!RegExp(r'^\d{6}$').hasMatch(value)) {
    return 'OTP must be 6 digits';
  }
  return null; 
}

String? validateEmailOrPhone(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter email or phone number';
  }

  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final phoneRegex = RegExp(r'^[0-9]{10}$');

  if (!emailRegex.hasMatch(value) && !phoneRegex.hasMatch(value)) {
    return 'Enter a valid email or 10-digit phone number';
  }

  return null;
}

String? validateDateofbirth(DateTime? date) {
  if (date == null) {
    return "Please select a date of birth";
  }
  return null;
}
