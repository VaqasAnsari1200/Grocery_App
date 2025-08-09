import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/resources/components/round_button_widget.dart';
import 'package:news_app/view/screens/splash_screen.dart';
import 'package:news_app/view_model/otp_verification_controller.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../view_model/mobile_login_controller.dart';
import '../screens/home_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  MobileLoginController mobileLoginController = Get.put(MobileLoginController());
  OtpVerificationController otpController = Get.put(OtpVerificationController());
  @override
  void initState() {
    super.initState();
    otpController.startTimer();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Verify your OTP'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30,),
            Obx((){
              return Align(
                alignment: Alignment.bottomLeft,
                  child: Text('otp sent to : ${mobileLoginController.numberController.value.text}'));
            }),
            SizedBox(height: 30,),
            Obx((){
              return Align(alignment: Alignment.bottomLeft,
                  child: Text('OTP will expire in 0:${otpController.resendTime.value.toString()} second'));
            }),
            SizedBox(height: 30,),
      Form(
        key: _formKey,
        child: Column(children: [
          Pinput(
            controller: otpController.otpDataController,
            validator: (value){
              if(value!.isEmpty){
                return 'Enter Otp';
                // return 'Enter OTP';
              }return null;
            },
            length: 6,
            autofocus: true,
          ),
        ],),
      ),
            SizedBox(height: 50,),
        RoundButtonWidget(title: 'Verify',callback: ()async{
          if(_formKey.currentState!.validate()){
            var sharedPref = await SharedPreferences.getInstance();
            sharedPref.setBool(SplashScreenState.KEYLOGIN, true);
              otpController.verifyOtp(otp: otpController.otpDataController.value.text,
                phone: mobileLoginController.numberController.value.text,
                verificationId: mobileLoginController.verificationId.value);
             Get.off(()=>HomeScreen());
           // bool success = await otpController.verifyOtp(otp: otp, phone: phone, verificationId: verificationId);
           //  if(success){
           //    Get.to(()=>HomeScreen());
           //  }else{
           //    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('otp verification failed')));
           //  }

          }
        },),
          ],
        ),
      ),
    );
  }
}
