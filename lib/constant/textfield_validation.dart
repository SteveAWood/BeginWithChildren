import 'package:BWC/constant/common_imports.dart';

String? requiredFieldValidator(String? value, {String errorMessage = requiredTxt}) {
  if (value == null || value.trim().isEmpty) {
    return errorMessage;
  }
  return null;
}

String? validatePhone(String? value) {
  final RegExp phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');

  if (value == null || value.isEmpty) {
    return requiredTxt;
  } else if (!phoneRegex.hasMatch(value)) {
    return 'Enter a valid phone number';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.trim().isEmpty) {
    return requiredTxt;
  }
  RegExp passwordRegExp = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$');
  if (!passwordRegExp.hasMatch(value)) {
    return passwordValidTxt;
  }
  return null;
}

String? validateConfirmPassword(String? value, String newPassword) {
  if (value == null || value.trim().isEmpty) {
    return requiredTxt;
  }
  if (value != newPassword) {
    return passDontMatch;
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return requiredTxt;
  }
  RegExp emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  if (!emailRegExp.hasMatch(value)) {
    return emailValidTxt;
  }
  return null;
}

String? validateUsername(String? value) {
  if (value == null || value.isEmpty) {
    return requiredTxt;
  }
  RegExp usernameRegExp = RegExp(r'^[a-zA-Z0-9@_]+$');
  if (!usernameRegExp.hasMatch(value)) {
    return usernameValidTxt;
  }
  return null;
}

String? validateInput(String? value) {
  if (value == null || value.trim().isEmpty) {
    return requiredTxt;
  }

  RegExp emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  RegExp usernameRegExp = RegExp(r'^[a-zA-Z0-9 _@]+$');

  if (emailRegExp.hasMatch(value)) {
    return null;
  } else if (usernameRegExp.hasMatch(value)) {
    return null;
  } else {
    return emailUsernameValidTxt;
  }
}

String? validateEmailMatch(String? value, String compareTo) {
  if (value == null || value.trim().isEmpty) {
    return requiredTxt;
  }
  if (value.trim().toLowerCase() != compareTo.trim().toLowerCase()) {
    return matchTxt;
  }
  return null;
}
