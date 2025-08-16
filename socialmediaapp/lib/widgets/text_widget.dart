import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';

Widget customtext(String title,double? width,) {
  return Row(
    children: [
      SizedBox(width: width),
      Text(
        title,
        style: TextStyle(fontSize: TSizes.fontSizeMd, fontWeight: TSizes.black),
      ),
    ],
  );
}

class CustomRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final double fontSize;
  final FontWeight fontWeight;

  const CustomRowWidget({
    super.key,
    required this.label,
    required this.value,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w500,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                label,
                style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
              ),
              const SizedBox(width: 4),
              const Text(":"),
            ],
          ),
          Text(
            value,
            style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
          ),
        ],
      ),
    );
  }
}