import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/validators/Auth_validators.dart';
import 'package:socialmediaapp/widgets/buttons_widget.dart';
import 'package:socialmediaapp/widgets/text_widget.dart';
import 'package:socialmediaapp/widgets/textfield_widgets.dart';
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Consumer<contollers>(
      builder: (context, forgotpasswordmodel, child) => Form(
        key: _formKey,
        child: Scaffold(
          backgroundColor: CColors.white,
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(Simages.applogo, width: TSizes.imageThumbSize),
                SizedBox(height: TSizes.defaultSpace),
                Text(
                  "Enter the email to get the OTP",
                  style: TextStyle(
                    fontSize: TSizes.fontSizeMd,
                    fontWeight: TSizes.black,
                  ),
                ),
                SizedBox(height: TSizes.defaultSpace),
                customtext("Email", TSizes.containerSizeMd),
                customTextfieldlogin_signup(
                  title1: "Email",
                  controller: forgotpasswordmodel.emailController,
                  validator: validateEmail,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: TSizes.spaceBtwInputFields),
                customForgotPassword(
                  context: context,
                  formKey: _formKey,
                  emailController:
                      forgotpasswordmodel.phonenumberController,
                ),
                SizedBox(height: TSizes.defaultSpace),
                customnavigatetologinbutton(context, "Back to login"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
