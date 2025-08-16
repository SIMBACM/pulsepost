import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/home/controllers/controllers.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/utils/local_storage/shared_preferences.dart';
import 'package:socialmediaapp/widgets/buttons_widget.dart';
import 'package:socialmediaapp/widgets/commonwidgets.dart';
import 'package:socialmediaapp/widgets/icons_widget.dart';
import 'package:socialmediaapp/widgets/text_widget.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  final greeting = Homeprovider().greetingmessage();
  @override
  Widget build(BuildContext context) {
    return Consumer<Homeprovider>(
      builder: (context, dashboadmodel, child) => Scaffold(
        appBar: CustomAppBar(),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < 3; i++)
                      TCircularContainer(
                        width: 20,
                        height: 4,
                        margin: EdgeInsets.only(right: 20),
                        backgroundColor: dashboadmodel.carousalindex == i
                            ? CColors.buttonPrimary
                            : CColors.grey,
                      ),
                  ],
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Text(
                  greeting,
                  style: TextStyle(fontSize: TSizes.fontSizeLg),
                ),
                IgnorePointer(
                  ignoring: true,
                  child: Slider(
                      value: dashboadmodel.slidevalue,
                      min: 0,
                      max: 4,
                      divisions: 4,
                      label: dashboadmodel.slidevalue.round().toString(),
                      onChanged: (value) async {
                        setState(() {
                          dashboadmodel.slidevalue = value;
                          dashboadmodel.confirmedCount.value += 1;
                        });
                        await AppPreferences.saveDouble(
                            "slide_value", dashboadmodel.slidevalue);
                      }),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: TSizes.containerSizeLg,
                  height: TSizes.containerHeightLg,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customicon(FontAwesomeIcons.instagram,
                                  TSizes.iconextraLg, CColors.accent),
                              const SizedBox(width: 8),
                              customtext("Instagram", TSizes.containerSizeSm),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: customIcon(
                                context,
                                FontAwesomeIcons.instagram,
                                TSizes.iconXs,
                                CColors.accent,
                                "Follow",
                                storagekey: "Follow",
                                OnSuccess: dashboadmodel.incrementslider),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: TSizes.containerSizeLg,
                  height: TSizes.containerHeightLg,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customicon(FontAwesomeIcons.facebook,
                                  TSizes.iconextraLg, CColors.buttonPrimary),
                              const SizedBox(width: 8),
                              customtext("Facebook", TSizes.containerSizeSm),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: customIcon(
                                context,
                                FontAwesomeIcons.facebook,
                                TSizes.iconXs,
                                CColors.buttonPrimary,
                                "Be a friend",
                                storagekey: "Be a friend",
                                OnSuccess: dashboadmodel.incrementslider),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: TSizes.containerSizeLg,
                  height: TSizes.containerHeightLg,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customicon(FontAwesomeIcons.whatsapp,
                                  TSizes.iconextraLg, CColors.success),
                              const SizedBox(width: 8),
                              customtext("Whatsapp", TSizes.containerSizeSm),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: customIcon(
                                context,
                                FontAwesomeIcons.whatsapp,
                                TSizes.iconXs,
                                CColors.success,
                                "Join",
                                storagekey: "Join",
                                OnSuccess: dashboadmodel.incrementslider),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: TSizes.containerSizeLg,
                  height: TSizes.containerHeightLg,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              customicon(FontAwesomeIcons.youtube,
                                  TSizes.iconextraLg, CColors.error),
                              const SizedBox(width: 8),
                              customtext("Youtube", TSizes.containerSizeSm),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: customIcon(context, FontAwesomeIcons.youtube,
                                TSizes.iconXs, CColors.error, "Subscribe",
                                storagekey: "Subscribe",
                                OnSuccess: dashboadmodel.incrementslider),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                customElevatedButton1(
                    dashboadmodel.confirmedCount, dashboadmodel.totalActions),
              ],
            ),
          ),
        ),
        bottomNavigationBar: custombottomnavigation(
          context,
          "Home",
          "Dashboard",
          "History",
          "Profile",
          0,
        ),
      ),
    );
  }
}
