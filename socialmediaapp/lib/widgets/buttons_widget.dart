import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/Pages/auth/view/forgot_password_screen.dart';
import 'package:socialmediaapp/Pages/auth/view/login_screen.dart';
import 'package:socialmediaapp/Pages/auth/view/signup_screen.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/utils/local_storage/shared_preferences.dart';
import 'package:socialmediaapp/validators/Auth_validators.dart';
import 'package:url_launcher/url_launcher.dart';

Widget customloginbutton({
  required BuildContext context,
  required GlobalKey<FormState> formKey,
}) {
  return Consumer<contollers>(
    builder: (context, loginmodel, child) => SizedBox(
      width: 200,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: CColors.buttonPrimary,
          foregroundColor: CColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.buttonRadius),
          ),
        ),
        onPressed: () {
          final form = formKey.currentState;

          if (form != null && form.validate()) {
            loginmodel.sendvaluestosigninapi(context);
          } else {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Form is invalid")));
          }
        },
        child: const Text(
          "Sign In",
          style: TextStyle(
            fontSize: TSizes.fontSizeLg,
            fontWeight: TSizes.black,
          ),
        ),
      ),
    ),
  );
}

Widget customforgotpasswordbutton(BuildContext context) {
  return TextButton(
    style: TextButton.styleFrom(foregroundColor: Colors.black),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ForgotPasswordScreen()),
      );
    },
    child: Text(
      "Forgot password",
      style: TextStyle(
        fontSize: TSizes.fontSizeLg,
        fontWeight: TSizes.extraBold,
      ),
    ),
  );
}

Widget custom_navigate_to_signup(BuildContext context) {
  return TextButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SignupScreen()),
      );
    },
    child: Text(
      "Signup",
      style: TextStyle(
        fontSize: TSizes.fontSizeLg,
        fontWeight: TSizes.extraBold,
        color: CColors.black,
      ),
    ),
  );
}

Widget customsignupbutton({
  required BuildContext context,
  required String title,
  required GlobalKey<FormState> formKey,
  required DateTime? dob,
  required void Function(String?) setDobErrorText,
}) {
  return Consumer<contollers>(
    builder: (context, buttonmodel, child) => SizedBox(
      width: TSizes.buttonWidth,
      height: TSizes.buttonHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: CColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.buttonRadius),
          ),
        ),
        onPressed: () {
          final isFormValid = formKey.currentState!.validate();
          final dobValidationMessage = validateDateofbirth(dob);
          setDobErrorText(dobValidationMessage);

          if (isFormValid && dobValidationMessage == null) {
            buttonmodel.sendvaluestosignupapi(context);

          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Fill the missing Fields")));
          }
        },
        child: Text(
          title,
          style: TextStyle(
            fontSize: TSizes.fontSizeLg,
            fontWeight: TSizes.black,
          ),
        ),
      ),
    ),
  );
}

Widget customnavigatetologinbutton(BuildContext context, String title) {
  return TextButton(
    style: TextButton.styleFrom(foregroundColor: Colors.black),
    onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
    },
    child: Text(
      title,
      style: TextStyle(
        fontSize: TSizes.fontSizeLg,
        fontWeight: TSizes.extraBold,
      ),
    ),
  );
}

Widget customForgotPassword({
  required BuildContext context,
  required GlobalKey<FormState> formKey,
  required TextEditingController emailController,
}) {
  return Consumer<contollers>(
    builder: (context, forgotpasswordmodel, child) => SizedBox(
      width: TSizes.buttonWidth,
      height: TSizes.buttonHeight,
      child: ElevatedButton(
        onPressed: () async {
          final form = formKey.currentState;

          if (form != null && form.validate()) {
            forgotpasswordmodel.sendvaluestoresetemailotp(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(' Please enter a valid email')),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          foregroundColor: CColors.textWhite,
          backgroundColor: CColors.buttonPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TSizes.inputFieldRadius),
          ),
        ),
        child: const Text(
          "Send OTP",
          style:
              TextStyle(fontSize: TSizes.fontSizeLg, fontWeight: TSizes.black),
        ),
      ),
    ),
  );
}

Widget customIcon(
  BuildContext context,
  IconData icon,
  double iconSize,
  Color color,
  String label, {
  required String storagekey,
  required VoidCallback OnSuccess,
}) {
  return FutureBuilder<bool>(
    future: isLabelFollowed(storagekey),
    builder: (context, snapshot) {
      if (!snapshot.hasData) {
        return const CircularProgressIndicator();
      }

      bool initialDisabled = snapshot.data!;

      return StatefulBuilder(
        builder: (context, setState) {
          bool isDisabled = initialDisabled;

          return ElevatedButton.icon(
            icon: Icon(icon, size: iconSize, color: color),
            label: Text(
              isDisabled ? "$label ✓" : label,
              style: TextStyle(color: color),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              elevation: 2,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            onPressed: isDisabled
                ? null
                : () async {
                    String url;

                    if (icon == FontAwesomeIcons.instagram) {
                      url = "https://www.instagram.com/ziya_academy_/?hl=en";
                    } else if (icon == FontAwesomeIcons.facebook) {
                      url =
                          "https://www.facebook.com/people/Ziya-Academy/61571052597141/?_rdr";
                    } else if (icon == FontAwesomeIcons.whatsapp) {
                      url = "https://www.ziyaacademy.co.in/";
                    } else {
                      url =
                          "https://www.youtube.com/@BLACKMAMBAGAMINGPESYOUTUBER";
                    }

                    final Uri uri = Uri.parse(url);

                    try {
                      await launchUrl(uri,
                          mode: LaunchMode.externalApplication);

                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Confirmation"),
                          content:
                              Text("Did you complete the '$label' action?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text("No"),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text("Yes"),
                            ),
                          ],
                        ),
                      );

                      if (confirmed == true) {
                        await markAsFollowed(storagekey);
                        OnSuccess();
                        setState(() {
                          isDisabled = true;
                        });
                      }
                    } catch (e) {
                      debugPrint("Error launching URL: $e");
                    }
                  },
          );
        },
      );
    },
  );
}

Widget customElevatedButton1(
    ValueNotifier<int> confirmedCount, int totalActions) {
  return ValueListenableBuilder<int>(
    valueListenable: confirmedCount,
    builder: (context, value, _) {
      return ElevatedButton(
        onPressed: value >= totalActions
            ? () {
                debugPrint("All actions completed");
              }
            : null,
        child: const Text("Confirm"),
      );
    },
  );
}
