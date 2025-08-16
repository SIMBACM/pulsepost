import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:socialmediaapp/utils/Apis/links.dart';
class PostApiServices {
  // SIGN UP API

  Future<dynamic> signUp(
      String fullName,
      String email,
      String phonenumber,
      String dob,
      String age,
      String gender,
      String address,
      String qualification,
      String occupation,
      String interest,
      String referralCode,
      String imagePath,
      String password) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.signuplink);
    var response = await client.post(
      apiurl,
      headers: <String, String>{
        "Content-Type": "application/json; charset=UTF-8"
      },
      body: jsonEncode(<String, String>{
        "sName": fullName,
        "sEmail": email,
        "sPhone": phonenumber,
        "sDoB": dob,
        "sAge": age,
        "sGender": gender,
        "sAddress": address,
        "sQualification": qualification,
        "sOccupation": occupation,
        "sInterests": interest,
        "Sreferralcode": referralCode,
        "Simagepath": imagePath,
        "sPassword": password
      }),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to sign up. Status: ${response.statusCode}");
    }
  }

  // SIGN IN API

  Future<dynamic> signin(String email, String password) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.signinLink);
    var response = await client.post(
      apiurl,
      headers: <String, String>{
        "Content-Type": "application/json; charset=UTF-8"
      },
      body: json.encode(<String, String>{
        "sEmail": email,
        "sPassword": password,
      }),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  // OTP SEND API

  Future<dynamic> sendOTP(String phone) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.sendOTPLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{
          "sPhone": phone,
        }));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  //  OTP VERIFICATION API

  Future<dynamic> verifyOTP(String phone, String otp) async {
    var client = http.Client();
    var apiurl = await Uri.parse(Links.verifyOTPLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{"sPhone": phone, "otp": otp}));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }
  // LOGIN SEND OTP

  Future<dynamic> loginsendOTP(String phone) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.loginsendOTPLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{
          "sPhone": phone,
        }));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  // LOGIN VERIFY OTP
  Future<dynamic> verifyOTPlogin(String phone, String otp) async {
    var client = http.Client();
    var apiurl = await Uri.parse(Links.loginverifyOTPLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{"sPhone": phone, "otp": otp}));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  // Reset password email OTP send

  Future<dynamic> resetemailotpsend(String email) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.resetemailotpsendLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{"sEmail": email}));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  // Reset email verify API
  Future<dynamic> resetemailotpverify(String email, String otp) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.resetemailotpverifyLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(<String, String>{"sEmail": email, "otp": otp}));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }

  // Reset password API
  Future<dynamic> resetpassword(String email, String newpassword) async {
    var client = http.Client();
    var apiurl = Uri.parse(Links.resetpasswordLink);
    var response = await client.post(apiurl,
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8"
        },
        body: json.encode(
            <String, String>{"sEmail": email, "newpassword": newpassword}));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed");
    }
  }
}
