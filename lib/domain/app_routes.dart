import 'package:flutter/material.dart';
import 'package:note_app/pages/favorite_page.dart';
import 'package:note_app/pages/home_page.dart';
import 'package:note_app/pages/upper_navigation_bar/upper_navigation_bar.dart';

import '../pages/authentication/login_screen.dart';
import '../pages/authentication/otp_verification.dart';
import '../pages/authentication/phone_number_checker.dart';
import '../pages/authentication/signup_screen.dart';
import '../pages/splash/splash_page.dart';

class AppRoutes{
  static const String splash_page = '/';
  static const String phone_number_checker_page = '/phone_number_checker_page';
  static const String otp_verification_page = '/otp_verification_page';
  static const String login_screen = '/login_screen';
  static const String signup_screen = '/signup_screen';
  static const String upper_navigation_bar_screen = '/upper_navigation_bar_screen';
  static const String home_page = '/home_page';
  static const String favorite_page = '/favorite_page';


  static Map<String, Widget Function(BuildContext)> getRoutes()=>{
    splash_page : (context) => SplashPage(),
    phone_number_checker_page : (context) => PhoneNumberChecker(),
    otp_verification_page : (context) => OtpVerification(),
    login_screen : (context) => LoginScreen(),
    signup_screen : (context) => SignupScreen(),
    upper_navigation_bar_screen : (context) => UpperNavigationBar(),
    home_page : (context) => HomePage(),
    favorite_page : (context) => FavoritePage(),

  };
}