import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/validators/Auth_validators.dart';
import 'package:socialmediaapp/widgets/buttons_widget.dart';
import 'package:socialmediaapp/widgets/commonwidgets.dart';
import 'package:socialmediaapp/widgets/container_widgets.dart';
import 'package:socialmediaapp/widgets/text_widget.dart';
import 'package:socialmediaapp/widgets/textfield_widgets.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  build(BuildContext context) {

    return Consumer<contollers>( // Provider consumer with model name
      builder: (context, allcontrollermodel, child) => Form(
        key: _formKey,
        child: Scaffold(
          backgroundColor: CColors.white,
          body: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: TSizes.defaultSpace),
                  Image.asset(Simages.applogo, width: TSizes.imageThumbSize),
                  SizedBox(height: TSizes.defaultSpace),
                  Text(
                    "Please enter your details below",
                    style: TextStyle(
                      fontSize: TSizes.fontSizeMd,
                      fontWeight: TSizes.black,
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBtwSections),

                  //  Profile picture selection using image picker

                  GestureDetector(
                    onTap: allcontrollermodel.pickimage,
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: allcontrollermodel.imagefile != null
                          ? FileImage(File(allcontrollermodel.imagefile!.path))
                          : const AssetImage(
                              Simages.applogo
                            ) as ImageProvider,
                      child: allcontrollermodel.imagefile == null
                          ? const Icon(
                              Icons.add_a_photo,
                              size: 40,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Full Name", TSizes.containerSizeMd),

                  //  Text fields for signup

                  customTextfieldlogin_signup(
                    title1: "Full Name",
                    controller: allcontrollermodel.fullNameController,
                    validator: validateFullName,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Email", TSizes.containerSizeMd),
                  customTextfieldlogin_signup(
                    title1: "Email",
                    controller: allcontrollermodel.emailController,
                    validator: validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Phonenumber", TSizes.containerSizeMd),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      customTextfieldlogin_signup(
                        title1: "Phonenumber",
                        controller: allcontrollermodel.phonenumberController,
                        validator: validatePhoneNumber,
                        width: 200,
                        keyboardType: TextInputType.phone,
                      ),
                      SizedBox(
                        width: TSizes.buttonElevation,
                      ),
                      OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              foregroundColor: CColors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                      TSizes.borderRadiusMd))),
                          onPressed: () =>
                              allcontrollermodel.senvaluestosendotp(context),
                          child: Text("Get OTP"))
                    ],
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("OTP", TSizes.containerSizeMd),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      customTextfieldlogin_signup(
                        title1: "OTP",
                        controller: allcontrollermodel.otpController,
                        validator: validateOTP,
                        width: 210,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(
                        width: TSizes.buttonElevation,
                      ),
                      OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              foregroundColor: CColors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                      TSizes.borderRadiusMd))),
                          onPressed: () =>
                              allcontrollermodel.sendvaluestoverifyOtp(context),
                          child: Text("Verifiy"))
                    ],
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Password", TSizes.containerSizeMd),
                  customTextfieldlogin_signup(
                    title1: "Password",
                    controller: allcontrollermodel.passwordController,
                    validator: validatePassword,
                    obscuretext: true,
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Date Of Birth", TSizes.containerSizeMd),
                  customcontainer(
                    Date: allcontrollermodel.Date,
                    onTap: (isFrom) =>
                        allcontrollermodel.selectDate(isFrom, context),
                    errorText: allcontrollermodel.dobErrorText,
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Age", TSizes.containerSizeMd),
                  customTextfieldlogin_signup(
                      title1: "Age",
                      controller: allcontrollermodel.ageController,
                      validator: validateDOBAge,
                      readonly: true,
                      filled: true,
                      keyboardType: TextInputType.number),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Gender", TSizes.containerSizeMd),
                  SizedBox(
                    width: 50,
                  ),
                  customSingleCheckboxGroup(
                    title: "Gender",
                    options: ["Male", "Female"],
                    selectedValue: allcontrollermodel.selectedgender,
                    onChanged: (value) {
                      setState(() {
                        allcontrollermodel.selectedgender = value;
                        allcontrollermodel.genderController.text = value;
                      });
                    },
                    validator: validateGender,
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Address", TSizes.containerSizeMd),
                  customTextfieldlogin_signup(
                      title1: "Address",
                      controller: allcontrollermodel.addressController,
                      validator: validateAddress,
                      keyboardType: TextInputType.streetAddress),
                  SizedBox(height: TSizes.inputFieldRadius),
                  SizedBox(
                    width: TSizes.buttonWidth,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: CColors.textWhite,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(
                                    TSizes.borderRadiusMd))),
                        onPressed:
                            allcontrollermodel.getCurrentPositionAndAddress,
                        child: Text("Tap here to get the location")),
                  ),
                  customtext("Qualification", TSizes.containerSizeMd),
                  customdropdown(
                      "Qualification",
                      allcontrollermodel.selectedQualification,
                      (value) => setState(() =>
                          allcontrollermodel.selectedQualification = value),
                      validateQualification,
                      allcontrollermodel.qualificationController,
                      (val) => print('Selected: $val'),
                      allcontrollermodel.selectedqualifications),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Occupation", TSizes.containerSizeMd),
                  customdropdown(
                      "Occupation",
                      allcontrollermodel.selectedoccupation,
                      (value) => setState(
                          () => allcontrollermodel.selectedoccupation = value),
                      validateOccupation,
                      allcontrollermodel.occupationController,
                      (val) => print('Selected: $val'),
                      allcontrollermodel.selectedOccupation),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customtext("Interest", TSizes.containerSizeMd),
                  SizedBox(
                    width: TSizes.buttonWidth,
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Select an interest',
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.grey, width: 1.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: allcontrollermodel.selectedHobbies
                          .map((option) => DropdownMenuItem<String>(
                                value: option,
                                child: Text(option),
                              ))
                          .toList(),
                      validator: validateInterest,
                      onChanged: (value) {
                        if (value != null &&
                            !allcontrollermodel.selectedhobbies
                                .contains(value)) {
                          setState(() {
                            allcontrollermodel.selectedhobbies.add(value);
                            allcontrollermodel.interestController.text =
                                allcontrollermodel.selectedhobbies.join('');
                          });
                        }
                      },
                    ),
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  Wrap(
                    spacing: 6,
                    children: allcontrollermodel.selectedhobbies.map((e) {
                      return Chip(
                        label: Text(e),
                        onDeleted: () {
                          setState(() {
                            allcontrollermodel.selectedhobbies.remove(e);
                          });
                        },
                      );
                    }).toList(),
                  ),
                  customtext(
                      "Referral code (optional)", TSizes.containerSizeMd),
                  customTextfieldlogin_signup(
                      title1: "Referral code",
                      controller: allcontrollermodel.referralCodeController,
                      validator: validateReferralCode,
                      keyboardType: TextInputType.number),
                  SizedBox(height: TSizes.inputFieldRadius),
                  customsignupbutton(
                    context: context,
                    dob: allcontrollermodel.Date,
                    title: "Sign up",
                    formKey: _formKey,
                    setDobErrorText: (error) {
                      setState(() {
                        allcontrollermodel.dobErrorText = error;
                      });
                    },
                  ),
                  SizedBox(height: TSizes.inputFieldRadius),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Already have and account?",
                        style: TextStyle(
                          fontSize: TSizes.fontSizeMd,
                          fontWeight: TSizes.extraLight,
                        ),
                      ),
                      customnavigatetologinbutton(context, "Login"),
                    ],
                  ),
                  SizedBox(height: 300),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
