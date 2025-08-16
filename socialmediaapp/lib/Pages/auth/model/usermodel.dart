// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
    String fullName;
    String email;
    String phonenumber;
    DateTime dob;
    String age;
    String gender;
    String address;
    String qualification;
    String occupation;
    String interest;
    String referralCode;
    String imagePath;

    Welcome({
        required this.fullName,
        required this.email,
        required this.phonenumber,
        required this.dob,
        required this.age,
        required this.gender,
        required this.address,
        required this.qualification,
        required this.occupation,
        required this.interest,
        required this.referralCode,
        required this.imagePath,
    });

    factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
        fullName: json["fullName"],
        email: json["email"],
        phonenumber: json["phonenumber"],
        dob: DateTime.parse(json["dob"]),
        age: json["age"],
        gender: json["gender"],
        address: json["address"],
        qualification: json["qualification"],
        occupation: json["occupation"],
        interest: json["interest"],
        referralCode: json["referralCode"],
        imagePath: json["imagePath"],
    );

    Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "email": email,
        "phonenumber": phonenumber,
        "dob": "${dob.year.toString().padLeft(4, '0')}-${dob.month.toString().padLeft(2, '0')}-${dob.day.toString().padLeft(2, '0')}",
        "age": age,
        "gender": gender,
        "address": address,
        "qualification": qualification,
        "occupation": occupation,
        "interest": interest,
        "referralCode": referralCode,
        "imagePath": imagePath,
    };
}
