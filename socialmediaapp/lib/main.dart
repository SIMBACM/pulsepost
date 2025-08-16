import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socialmediaapp/Pages/auth/controllers/allcontrollers.dart';
import 'package:socialmediaapp/Pages/home/controllers/controllers.dart';
import 'package:socialmediaapp/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
  String fullName = prefs.getString("fullName") ?? "";
  runApp(MyApp(
    isLoggedIn: isLoggedIn,
    fullName: fullName,
  ));
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String fullName;
  const MyApp({super.key, required this.isLoggedIn, required this.fullName});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => contollers()),
        ChangeNotifierProvider(create: (context) => Homeprovider())
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        home: SplashScreen(
          isLoggedIn: isLoggedIn,
          fullName: fullName,
        ),
      ),
    );
  }
}
