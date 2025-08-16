import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/home/controllers/controllers.dart';
import 'package:socialmediaapp/Pages/home/view/profile.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:url_launcher/url_launcher.dart';

Widget custombottomnavigation(
  BuildContext context,
  String title,
  String title1,
  String title2,
  String title3,
  int currentIndex,
) {
  return BottomNavigationBar(
    currentIndex: currentIndex,
    backgroundColor: Color.fromARGB(255, 255, 255, 255),
    selectedItemColor: Colors.blue,
    unselectedItemColor: Color.fromARGB(255, 157, 156, 156),
    type: BottomNavigationBarType.fixed,
    onTap: (index) {
      if (index == currentIndex) return;
      switch (index) {
        case 0:
          Navigator.pushReplacementNamed(context, '/dashboard');
          break;
        case 1:
          break;
        case 2:
          Navigator.pushReplacementNamed(context, '/holiday');
          break;
        case 3:
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Profile()),
          );
          break;
      }
    },
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: title),
      BottomNavigationBarItem(icon: Icon(Icons.history), label: title1),
      BottomNavigationBarItem(icon: Icon(Icons.holiday_village), label: title2),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: title3),
    ],
  );
}

Widget customSingleCheckboxGroup({
  required String title,
  required List<String> options,
  required String? selectedValue,
  required Function(String) onChanged,
  String? Function(String?)? validator,
}) {
  return FormField<String>(
    initialValue: selectedValue,
    validator: validator,
    builder: (FormFieldState<String> state) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...options.map((option) {
            final isChecked = state.value == option;
            return Padding(
              padding: const EdgeInsets.only(left: TSizes.xl),
              child: CheckboxListTile(
                title: Text(option, style: TextStyle(fontSize: 12)),
                value: isChecked,
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (bool? value) {
                  if (value == true) {
                    state.didChange(option);
                    onChanged(option);
                  } else {
                    state.didChange(null);
                    onChanged("");
                  }
                },
              ),
            );
          }).toList(),
          if (state.hasError)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                state.errorText!,
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
        ],
      );
    },
  );
}

Widget customdropdown(
  String title,
  String? selectedValue,
  void Function(String?) onChanged,
  String? Function(String?)? validator,
  TextEditingController commonController,
  Function(String) commonChanged,
  List<String> itemsList, {
  bool isOtherSelected = false,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: TSizes.buttonWidth,
        child: DropdownButtonFormField<String>(
          value: selectedValue,
          onChanged: (value) {
            onChanged(value);
            if (value != null) {
              commonChanged(value);
              if (value != "Others") {
                commonController.text = value;
              } else {
                commonController.clear();
              }
            }
          },
          validator: validator,
          decoration: InputDecoration(
            hintText: title,
            hintStyle: const TextStyle(
              color: Color.fromARGB(255, 160, 158, 158),
              fontSize: 14,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 16,
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey, width: 1.2),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          style: const TextStyle(fontSize: 14, color: Colors.black),
          items: itemsList
              .map(
                (type) => DropdownMenuItem(
                  value: type,
                  child: Text(type, style: const TextStyle(fontSize: 14)),
                ),
              )
              .toList(),
        ),
      ),
      if (selectedValue == "Others")
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: SizedBox(
            width: TSizes.buttonWidth,
            child: TextFormField(
              controller: commonController,
              decoration: const InputDecoration(
                hintText: "Please specify",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
              onChanged: commonChanged,
            ),
          ),
        ),
    ],
  );
}

class CustomSlider extends StatelessWidget {
  const CustomSlider({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    required this.linkUrl,
    this.applyImageRadius = true,
    this.fit = BoxFit.cover,
    this.backgroundColor = CColors.white,
    this.padding,
    this.isNetworkImage = false,
    this.border = const Border(),
    this.borderRadius = TSizes.borderRadiusMd,
  });

  final double? width, height;
  final String imageUrl;
  final String linkUrl;
  final bool applyImageRadius;
  final BoxBorder border;
  final BoxFit? fit;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final double borderRadius;

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Homeprovider>(
      builder: (context, urlmodel, child) => GestureDetector(
        onTap: () => _launchURL(linkUrl),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          decoration: BoxDecoration(
            border: border,
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: ClipRRect(
            borderRadius: applyImageRadius
                ? BorderRadius.circular(TSizes.borderRadiusLg)
                : BorderRadius.zero,
            child: Image(
              image: isNetworkImage
                  ? NetworkImage(imageUrl)
                  : AssetImage(imageUrl) as ImageProvider,
              fit: fit,
            ),
          ),
        ),
      ),
    );
  }
}

class TCircularContainer extends StatelessWidget {
  const TCircularContainer({
    super.key,
    this.child,
    this.width = 400,
    this.height = 400,
    this.radius = 400,
    this.padding = 0,
    this.margin,
    this.backgroundColor = CColors.white,
  });

  final double? width;
  final double? height;
  final double? radius;
  final double padding;
  final EdgeInsets? margin;
  final Widget? child;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius ?? 0),
        color: backgroundColor,
      ),
      child: child,
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 80,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            customlogoincircleavatar(Simages.applogo, context),
            SizedBox(width: 10),
            customnotificationicon(),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90);
}

Widget customlogoincircleavatar(String assetPath, BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Profile()),
      );
    },
    child: CircleAvatar(
      backgroundColor: Colors.white,
      backgroundImage: AssetImage(assetPath),
      radius: 40,
    ),
  );
}

Widget customnotificationicon() {
  return CircleAvatar(
    backgroundColor: Colors.blue,
    radius: 30,
    child: Icon(Icons.notifications_active_outlined, color: Colors.white),
  );
}

class CardWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final double width;
  final double height;
  final double borderRadius;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final Color? iconColor;

  const CardWidget({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.width = 150,
    this.height = 100,
    this.borderRadius = 20.0,
    this.backgroundColor,
    this.textStyle,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        height: height,
        child: Card(
          color: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: iconColor ?? Colors.black, size: 30),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: TSizes.fontSizeMd,
                    fontWeight: TSizes.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
