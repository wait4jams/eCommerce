import 'package:ecomm_395/ui/pages/dashBoard.dart';
import 'package:ecomm_395/ui/pages/splash_page.dart';
import 'package:flutter/cupertino.dart';

import '../../ui/pages/cart_page.dart';
import '../../ui/pages/detail_page.dart';
import '../../ui/pages/home_page.dart';
import '../../ui/pages/login_page.dart';
import '../../ui/pages/signUp_page.dart';

class AppRoutes{
  static const String SplashScreen="/";
  static const String LoginScreen="/login";
  static const String SignUpScreen="/signUp";
  static const String Dashboard="/dashboard";
  static const String HomeScreen="/home";
  static const String DetailScreen="/detail";
  static const String CartScreen="/cart";

  static Map<String,WidgetBuilder> mRoutes={
 SplashScreen: (context) => const SplashPage(),
 LoginScreen: (context) => const LoginPage(),
 SignUpScreen: (context) => const SignUpPage(),
 HomeScreen: (context) => const HomePage(),
    Dashboard: (context) =>  DashBoardPage(),
    //DetailScreen: (context) =>DetailPage(),
    CartScreen: (context) =>CartPage(),
  };

}