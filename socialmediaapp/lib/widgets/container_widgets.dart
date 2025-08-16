import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/widgets/text_widget.dart';
Widget customcontainer({
  required DateTime? Date,
  required void Function(bool isFromDate) onTap,
  String? errorText,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      GestureDetector(
        onTap: () => onTap(false),
        child: Container(
          width: TSizes.buttonWidth,
          height: TSizes.buttonHeight,
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: errorText == null ? CColors.success : CColors.error,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.calendar_today, color: Colors.black, size: 20),
              SizedBox(width: 10),
              Text(
                Date != null ? "${Date.day}/${Date.month}/${Date.year}" : "DOB",
                style: TextStyle(
                  color: CColors.black,
                  fontSize: TSizes.fontSizeMd,
                ),
              ),
            ],
          ),
        ),
      ),
      if (errorText != null)
        Padding(
          padding: const EdgeInsets.only(left: 12.0, top: 4),
          child: Text(
            errorText,
            style: TextStyle(color: CColors.error, fontSize: TSizes.fontSizeSm),
          ),
        ),
    ],
  );
}

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 380,
      height: 200,
      child: Card(
        color: CColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CustomRowWidget(label: "Wallet Points", value: "₹1000"),
              SizedBox(height: 12),
              CustomRowWidget(label: "Total Credits", value: "700"),
              SizedBox(height: 12),
              CustomRowWidget(label: "Tasks Completed", value: "20"),
            ],
          ),
        ),
      ),
    );
  }
}

