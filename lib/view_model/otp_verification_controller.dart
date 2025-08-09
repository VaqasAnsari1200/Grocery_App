import 'dart:async';
import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/view/auth/refresh.dart';
import 'package:news_app/view_model/login_controller.dart';

import '../view/auth/mobile_login_screen.dart';
import 'mobile_login_controller.dart';

class OtpVerificationController extends GetxController{
  MobileLoginController loginController = Get.put(MobileLoginController());

  RxInt resendTime =60.obs;
  late Timer countDownTimer;
  final otpDataController = TextEditingController();
  RxBool isLoading = false.obs;
  var loginData = {}.obs;
  var errorMessage = ''.obs;
  var referenceToken = true.obs;

  void startTimer(){
    countDownTimer = Timer.periodic(const Duration(seconds: 1), (timer){
      resendTime = resendTime-1;
      if(resendTime<1){
        countDownTimer.cancel();
      }
       });
  }

  Future<bool> verifyOtp({required String otp, required String phone,required String verificationId,}) async {
    isLoading.value = true;
    final response = await http.post(Uri.parse('https://api.rezood.com/api/auth/login/otp/verify'),
    headers: {
      "Content-Type": "application/json"
    },
      body: jsonEncode({
         //"phone": loginController.numberController.value.text,
        "phone": "9011536149",
        "otp": "252525",
        "verificationId": "75687445",
      })
    );
    var data = jsonDecode(response.body);

    try{
      if(response.statusCode==200){

        print("response status : ${response.statusCode}");
        print("response status : ${response.body}");
        loginData.value=data;
        // Get.snackbar('Success', 'OTP verified successfully');
         return true;
      }
      else  if (response.statusCode == 401){
        if(referenceToken.isTrue){
          bool tokenRefreshed = await RefreshToken().Refreshtokenfunction();
          if(tokenRefreshed){
            return verifyOtp(otp: otp, phone: phone, verificationId: verificationId);
          }MobileLoginScreen();
        }throw Exception('Unauthorized');
        print("refresh token  api ");
        print("again call the same api");
        verifyOtp(otp: otp, phone: phone, verificationId: verificationId) ;
      }
      else {
        print(data['message']);
        // errorMessage.value = data['message'] ?? 'An unknown error occurred';
        //Get.snackbar('Error', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
 return false;
      }
    }catch(e){
      // errorMessage.value = 'Something went wrong';
      // Get.snackbar('Error', errorMessage.value, backgroundColor: Colors.red, colorText: Colors.white);
    }finally{
      isLoading.value = false;
       return false;
    }
  }
}