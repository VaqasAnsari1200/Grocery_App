import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/resources/routes/app_routes.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/view/auth/login_screen.dart';
import 'package:news_app/view/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/mobile_login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  static const String KEYLOGIN = 'login';
  @override
  void initState() {
    super.initState();
    whereToGo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Center(child: Image.asset('assets/images/spone.png')),
          SizedBox(height: 20,),
          SpinKitPouringHourGlassRefined(
            color: Colors.blue,
            size: 40,
          ),
      ],),
    );
  }

  void whereToGo() async{
    var sharedPref = await SharedPreferences.getInstance();
   var isLoggedIn = sharedPref.getBool(KEYLOGIN);

   Timer(Duration(seconds: 5),(){
     if(isLoggedIn!=null){
       if(isLoggedIn){
        Get.offNamed(RoutesName.homeScreen);
       }else{
         Get.toNamed(RoutesName.mobileLoginScreen);
       }
     }else{
      Get.toNamed(RoutesName.mobileLoginScreen);
     }
   });

  }
}
