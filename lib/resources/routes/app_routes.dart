

import 'package:get/get.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/view/auth/mobile_login_screen.dart';
import 'package:news_app/view/auth/otp_verification_screen.dart';
import 'package:news_app/view/screens/home_screen.dart';
import 'package:news_app/view/screens/product_screen.dart';
import 'package:news_app/view/screens/splash_screen.dart';

class AppRoutes {

  static appRoutes()=>[
   GetPage(
     name: RoutesName.splashScreen,
       page: ()=>SplashScreen(),
     transitionDuration: Duration(milliseconds: 200),
     transition: Transition.leftToRightWithFade,
   ),
    GetPage(
      name: RoutesName.mobileLoginScreen,
      page: ()=>MobileLoginScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.otpVerificationScreen,
      page: ()=>OtpVerificationScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.homeScreen,
      page: ()=>HomeScreen(),
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.productScreen,
      page: (){
        final index = Get.arguments as int;
        return ProductScreen(index: index);
      },
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),
  ];
}