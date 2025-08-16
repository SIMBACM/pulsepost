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
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Consumer<contollers>(  // Provider
      builder: (context, loginmodel, child) => Form(
        key: _formKey,
        child: Scaffold(
          backgroundColor: CColors.white,
          body: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(Simages.applogo, width: TSizes.imageThumbSize),
                  SizedBox(height: TSizes.spaceBtwSections),
                  Text(
                    "Sign In Here",
                    style: TextStyle(
                      fontSize: TSizes.fontSizeLg,
                      fontWeight: TSizes.extraBold,
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBtwSections),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 200,
                        height: 300,
                        child: Card(
                          color: CColors.textWhite,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              customtext("Email", TSizes.containerSizeMd),

                              //  Text field
                              
                              customTextfieldlogin_signup(
                                  title1: "Email",
                                  controller: loginmodel.emailController,
                                  validator: validateEmail,
                                  width: 150,
                                  keyboardType: TextInputType.emailAddress),
                              SizedBox(height: TSizes.spaceBtwInputFields),
                              customtext("Password", TSizes.containerSizeMd),
                              customTextfieldlogin_signup(
                                  title1: "Password",
                                  controller: loginmodel.passwordController,
                                  validator: validatePassword,
                                  width: 150,
                                  obscuretext: true,
                                  keyboardType: TextInputType.visiblePassword),
                              SizedBox(height: 20),
                              customloginbutton(
                                context: context,
                                formKey: _formKey,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text("OR"),
                      SizedBox(
                        width: 200,
                        height: 300,
                        child: Card(
                          color: CColors.textWhite,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              customtext("Mobile", TSizes.containerSizeMd),
                              customTextfieldlogin_signup(
                                  title1: "Mobile",
                                  controller: loginmodel.phonenumberController,
                                  width: 150,
                                  keyboardType: TextInputType.emailAddress),
                              SizedBox(height: TSizes.defaultSpace),
                              OutlinedButton(
                                  onPressed: () {
                                    loginmodel
                                        .sendvaluestosendotplogin(context);
                                  },
                                  child: Text("Get otp")),
                              customtext("OTP", TSizes.containerSizeMd),
                              customTextfieldlogin_signup(
                                  title1: "OTP",
                                  controller: loginmodel.otpController,
                                  width: 150,
                                  obscuretext: true,
                                  keyboardType: TextInputType.visiblePassword),
                              SizedBox(height: TSizes.defaultSpace),
                              OutlinedButton(
                                  onPressed: () {
                                    loginmodel
                                        .sendvaluestoverifyOtplogin(context);
                                  },
                                  child: Text("Sign in with OTP"))
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      customforgotpasswordbutton(context),
                      SizedBox(width: TSizes.spaceLarge),
                      custom_navigate_to_signup(context),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
