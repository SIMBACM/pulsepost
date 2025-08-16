import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
Widget customTextfieldlogin_signup({
  required String title1,
  required TextEditingController controller,
   String? Function(String?)? validator,
  bool readonly = false,
  bool obscuretext = false,
  bool filled = false,
  bool showSuccess = false,
  bool showError = false,
  double? width,
  required TextInputType keyboardType,
}) {
  final Color borderColor = showError
      ? CColors.error
      : showSuccess
          ? CColors.success
          : Colors.grey;

  return SizedBox(
    width: width ?? TSizes.buttonWidth,
    child: TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      readOnly: readonly,
      obscureText: obscuretext,
      validator: validator,
      decoration: InputDecoration(
        hintText: title1,
        filled: filled,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
  );
}

