import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import 'package:image_picker/image_picker.dart';
import 'package:socialmediaapp/Pages/auth/controllers/services/authapis.dart';
import 'package:socialmediaapp/Pages/auth/view/login_screen.dart';
import 'package:socialmediaapp/Pages/auth/view/newpassword.dart';
import 'package:socialmediaapp/Pages/auth/view/otpverification.dart';
import 'package:socialmediaapp/Pages/home/view/dashboard.dart';
import 'package:socialmediaapp/utils/local_storage/shared_preferences.dart';

class contollers extends ChangeNotifier {
  // ALL variables in Auth

  String errorMessage = '';
  XFile? imagefile;
  DateTime? Date;
  String? verificationid;
  bool isOtpSent = false;
  TextEditingController dobAgeController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  String? dobErrorText;
  TextEditingController addressController = TextEditingController();

  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phonenumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController genderController = TextEditingController();

  TextEditingController qualificationController = TextEditingController();
  TextEditingController occupationController = TextEditingController();
  TextEditingController interestController = TextEditingController();
  TextEditingController referralCodeController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  TextEditingController emailphonecontroller = TextEditingController();
  TextEditingController newpasswordContrller = TextEditingController();

  String? selectedQualification;
  String? selectedoccupation;
 List <String> selectedhobbies = [];

  // List for selecting genders

  List<String> selectedGenders = [];

  // List of Qualifications

  List<String> selectedqualifications = [
    'High School',
    'Diploma',
    'Bachelor\'s Degree',
    'Master\'s Degree',
    'Ph.D.',
    'Others',
  ];

  // List of Occupations

  List<String> selectedOccupation = [
    'Software Engineer',
    'Doctor',
    'Teacher',
    'Nurse',
    'Electrician',
    'Mechanic',
    'Driver',
    'Accountant',
    'Business Owner',
    'Farmer',
    'Police Officer',
    'Engineer',
    'Sales Executive',
    'Plumber',
    'Carpenter',
    'Artist',
    'Lawyer',
    'Government Employee',
    'Unemployed',
    'Student',
  ];
  // List of hobbies

  List<String> selectedHobbies = [
    'Reading',
    'Traveling',
    'Photography',
    'Cooking',
    'Gardening',
    'Drawing',
    'Painting',
    'Playing Music',
    'Singing',
    'Dancing',
    'Hiking',
    'Cycling',
    'Fishing',
    'Gaming',
    'Writing',
    'Yoga',
    'Swimming',
    'Running',
    'Collecting (e.g. stamps, coins)',
    'Watching Movies',
  ];

  String selectedgender = "";

  // For image picker logic

  Future<void> pickimage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    imagefile = image;
    notifyListeners();
  }

  //  Logic of date of birth
  void selectDate(bool isDate, BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      Date = pickedDate;

      final today = DateTime.now();
      int age = today.year - pickedDate.year;
      if (today.month < pickedDate.month ||
          (today.month == pickedDate.month && today.day < pickedDate.day)) {
        age--;
      }
      ageController.text = age.toString();
      dobErrorText = null;
      notifyListeners();
    }
  }

  // Logic of geolocator and to location to placemark

  Future<void> getCurrentPositionAndAddress() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location service are disabled');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception("Permission denied");
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied.');
      }
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placemarks[0];
      String address =
          ' ${place.locality}, ${place.administrativeArea}, ${place.postalCode}';
      addressController.text = address;
    } catch (e) {
      print('Error: $e');
    }
    notifyListeners();
  }

  // Api for Signup

  void sendvaluestosignupapi(BuildContext context) async {
    try {
      final response = await PostApiServices().signUp(
          fullNameController.text,
          emailController.text,
          phonenumberController.text,
          dobAgeController.text,
          ageController.text,
          genderController.text,
          addressController.text,
          qualificationController.text,
          occupationController.text,
          interestController.text,
          referralCodeController.text,
          imagefile?.path ?? "",
          passwordController.text);
      if (response["status"] == "success") {
        print("User Signed up successfully");
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Signed up successfully")));
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => LoginScreen()));
      } else {
        errorMessage = response["message"];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    notifyListeners();
  }

  // SIGN IN API
  void sendvaluestosigninapi(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .signin(emailController.text, passwordController.text);
      if (response['status'] == 'success') {
        final fullName = response['fullname'] ?? "";
        print("User signed in successfully with name: $fullName");
        print("Response: $response");
        await saveloginstate(fullName);
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => Dashboard(fullName: fullName)));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    notifyListeners();
  }

  // SEND OTP API
  void senvaluestosendotp(BuildContext context) async {
    try {
      final response =
          await PostApiServices().sendOTP(phonenumberController.text);
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Send otp Successfully")));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
    notifyListeners();
  }

  // VERIFY OTP API CALL
  void sendvaluestoverifyOtp(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .verifyOTP(phonenumberController.text, otpController.text);
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Verified successfully")));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    notifyListeners();
  }

// LOGIN SEND OTP API CALL

  void sendvaluestosendotplogin(BuildContext context) async {
    try {
      final response =
          await PostApiServices().loginsendOTP(phonenumberController.text);
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Send otp Successfully")));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
    notifyListeners();
  }

  // LOGIN VERIFY OTP API CALL

  void sendvaluestoverifyOtplogin(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .verifyOTPlogin(phonenumberController.text, otpController.text);
      if (response['status'] == 'success') {
        final fullName = response['Username'] ?? "";
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Sign in successfull")));

        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => Dashboard(
                      fullName: fullName,
                    )));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    notifyListeners();
  }

// API CALL FOR RESET PASSWORD OTP SEND TO EMAIL

  void sendvaluestoresetemailotp(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .resetemailotpsend(emailController.text.trim());
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("OTP send via Email")));

        Navigator.push(
            context, MaterialPageRoute(builder: (_) => Otpverification()));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    notifyListeners();
  }

//  API CALL FOR RESET PASSWORD VERIFY EMAIL WITH OTP

  void sendvaluestoemailverifyotp(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .resetemailotpverify(emailController.text, otpController.text);
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Email verified successfully")));
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => Newpassword()));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
  }

  //  API CALL FOR RESET PASSWORD
  void sendvaluestoresetpassword(BuildContext context) async {
    try {
      final response = await PostApiServices()
          .resetpassword(emailController.text, passwordController.text);
      if (response['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Password reseted successfully")));
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => LoginScreen()));
      } else {
        errorMessage = response['message'];
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
  }
}
