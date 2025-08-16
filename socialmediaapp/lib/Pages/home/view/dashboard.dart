import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:socialmediaapp/Pages/home/controllers/controllers.dart';
import 'package:socialmediaapp/Pages/home/view/location.dart';
import 'package:socialmediaapp/utils/constants/colors.dart';
import 'package:socialmediaapp/utils/constants/images.dart';
import 'package:socialmediaapp/utils/constants/sizes.dart';
import 'package:socialmediaapp/utils/constants/url.dart';
import 'package:socialmediaapp/widgets/commonwidgets.dart';
import 'package:socialmediaapp/widgets/container_widgets.dart';
import 'package:socialmediaapp/widgets/text_widget.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key, required this.fullName});
  final String fullName;

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String? initialcity = "Palakkad";

  final Map<String, List<Map<String, String>>> citymapimage = {
    'Palakkad': [
      {'image': Simages.iphone, 'url': Uurls.iphone},
      {'image': Simages.iqoo, 'url': Uurls.iqoo},
      {
        'image': Simages.samsung,
        'url': Uurls.samsung,
      },
    ],
    'Thrissur': [
      {'image': Simages.asus, 'url': Uurls.asus},
      {'image': Simages.redmi, 'url': Uurls.redmi},
      {'image': Simages.oneplus, 'url': Uurls.oneplus},
    ],
    'Kochi': [
      {'image': Simages.oneplus, 'url': Uurls.oneplus},
      {'image': Simages.redmi, 'url': Uurls.redmi},
      {'image': Simages.asus, 'url': Uurls.asus},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final imagesForCity = citymapimage[initialcity]!;

    return Consumer<Homeprovider>(
      builder: (context, maindashboardmodel, child) => Scaffold(
        backgroundColor: CColors.white,
        appBar: CustomAppBar(),
        body: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                customtext("Search city", 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    value: initialcity,
                    isExpanded: true,
                    onChanged: (value) {
                      setState(() {
                        initialcity = value!;
                      });
                    },
                    items: citymapimage.keys.map((city) {
                      return DropdownMenuItem(
                        value: city,
                        child: Text(city),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(TSizes.defaultSpace),
                  child: CarouselSlider(
                    items: imagesForCity.map((data) {
                      return CustomSlider(
                        imageUrl: data['image']!,
                        linkUrl: data['url']!,
                      );
                    }).toList(),
                    options: CarouselOptions(
                      height: 200,
                      autoPlay: true,
                      viewportFraction: 1.1,
                      onPageChanged: (index, reason) {
                        maindashboardmodel.updatecarousal(index);
                      },
                    ),
                  ),
                ),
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
                        backgroundColor: maindashboardmodel.carousalindex == i
                            ? CColors.buttonPrimary
                            : CColors.grey,
                      ),
                  ],
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Text(
                  "${maindashboardmodel.greetingmessage()}, ${widget.fullName}",
                  style: TextStyle(fontSize: TSizes.fontSizeLg),
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                CustomCard(),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CardWidget(
                      icon: FontAwesomeIcons.folderOpen,
                      label: "View Tasks",
                      iconColor: CupertinoColors.activeBlue,
                      onTap: () {},
                      width: 175,
                      backgroundColor: Color.fromARGB(255, 163, 209, 246),
                    ),
                    CardWidget(
                      icon: FontAwesomeIcons.wallet,
                      label: "Wallet",
                      iconColor: CupertinoColors.activeBlue,
                      onTap: () {},
                      width: 175,
                      backgroundColor: Color.fromARGB(255, 163, 209, 246),
                    ),
                  ],
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CardWidget(
                      icon: FontAwesomeIcons.solidClock,
                      label: "List of tasks",
                      iconColor: CupertinoColors.activeBlue,
                      onTap: () {},
                      width: 175,
                      backgroundColor: Color.fromARGB(255, 163, 209, 246),
                    ),
                    CardWidget(
                      icon: FontAwesomeIcons.share,
                      label: "Location",
                      iconColor: CupertinoColors.activeBlue,
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => Location()));
                      },
                      width: 175,
                      backgroundColor: Color.fromARGB(255, 163, 209, 246),
                    ),
                  ],
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
                Padding(
                  padding: const EdgeInsets.all(TSizes.defaultSpace),
                  child: CarouselSlider(
                    items: imagesForCity.map((data) {
                      return CustomSlider(
                        imageUrl: data['image']!,
                        linkUrl: data['url']!,
                      );
                    }).toList(),
                    options: CarouselOptions(
                      height: 200,
                      autoPlay: true,
                      viewportFraction: 1.1,
                      onPageChanged: (index, reason) {
                        maindashboardmodel.updatefootercrousel(index);
                      },
                    ),
                  ),
                ),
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
                        backgroundColor:
                            maindashboardmodel.footerCarousalIndex == i
                                ? CColors.buttonPrimary
                                : CColors.grey,
                      ),
                  ],
                ),
                SizedBox(
                  height: TSizes.spaceBtwItems,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
