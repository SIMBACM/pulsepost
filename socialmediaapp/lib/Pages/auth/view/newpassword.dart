import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/validators/Auth_validators.dart';
import 'package:socialmediaapp/widgets/textfield_widgets.dart';
class Newpassword extends StatelessWidget {
  const Newpassword({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Consumer<contollers>(
      builder: (context, newpasswordmodel, child) => Form(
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
                  "Change the password here",
                  style: TextStyle(
                    fontSize: TSizes.fontSizeMd,
                    fontWeight: TSizes.black,
                  ),
                ),
                SizedBox(height: TSizes.defaultSpace),
                customTextfieldlogin_signup(
                  title1: "Password",
                  controller: newpasswordmodel.passwordController,
                  validator: validatePassword,
                  obscuretext: true,
                  keyboardType: TextInputType.visiblePassword,
                ),
                SizedBox(
                  height: TSizes.spaceBtwInputFields,
                ),
                customTextfieldlogin_signup(
                  title1: "Confirm password",
                  controller: newpasswordmodel.newpasswordContrller,
                  validator: (value) => validateConfirmPassword(
                      value, newpasswordmodel.passwordController.text),
                  obscuretext: true,
                  keyboardType: TextInputType.visiblePassword,
                ),
                SizedBox(
                  height: TSizes.spaceBtwInputFields,
                ),
                ElevatedButton(
                    onPressed: () async {
                      final form = _formKey.currentState;
                      if (form != null && form.validate()) {
                        newpasswordmodel.sendvaluestoresetpassword(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Enter valid OTP")),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: CColors.buttonPrimary,
                        foregroundColor: CColors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(
                                TSizes.borderRadiusLg))),
                    child: Text(
                      "Reset Password",
                      style: TextStyle(
                          fontSize: TSizes.fontSizeLg,
                          fontWeight: TSizes.black),
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
