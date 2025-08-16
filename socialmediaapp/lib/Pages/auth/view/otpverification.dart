import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/validators/Auth_validators.dart';
import 'package:socialmediaapp/widgets/textfield_widgets.dart';

class Otpverification extends StatelessWidget {
  const Otpverification({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Consumer<contollers>(
      builder: (context, otpmodel, child) => Form(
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
                  "Verify the OTP",
                  style: TextStyle(
                    fontSize: TSizes.fontSizeMd,
                    fontWeight: TSizes.black,
                  ),
                ),
                SizedBox(height: TSizes.defaultSpace),
                customTextfieldlogin_signup(
                  title1: "OTP",
                  controller: otpmodel.otpController,
                  validator: validateOTP,
                  width: 200,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: TSizes.spaceBtwInputFields,
                ),
                ElevatedButton(
                    onPressed: () {
                      final form = _formKey.currentState;
                      if (form != null && form.validate()) {
                        otpmodel.sendvaluestoemailverifyotp(context);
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
                                TSizes.borderRadiusMd))),
                    child: Text("Verify OTP",
                        style: TextStyle(
                            fontSize: TSizes.fontSizeLg,
                            fontWeight: TSizes.black)))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
