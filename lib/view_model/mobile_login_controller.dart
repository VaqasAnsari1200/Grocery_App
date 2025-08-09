import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class MobileLoginController extends GetxController{


 final numberController = TextEditingController().obs;
 RxBool isLoading = true.obs;
 RxString verificationId = ''.obs;
 var loginData = {}.obs;
 var errorMessagea = ''.obs;


 Future<bool> loginApi() async {
   isLoading.value = true;
  try{
    final response = await http.post(Uri.parse('https://api.rezood.com/api/auth/login/otp'),
        body: {

          "phone": numberController.value.text,
          "token": "token",
          "device": "ANDROID"

        });
    var data = jsonDecode(response.body);
    print(data);
    print(response.statusCode);
    if(response.statusCode==200){
      loginData.value = data;
      verificationId.value = data['verificationId'];
      Get.snackbar('Otp', "otp sent ");
      return true;
    }else{
      // Get.snackbar('Error', errorMessagea.value);
      errorMessagea.value = data['message'] ?? 'An unknown error occurred';
      Get.snackbar('Error', errorMessagea.value, backgroundColor: Colors.grey, colorText: Colors.white);
      return false;
    }
  }catch(e){
    // throw Exception('error');
    errorMessagea.value = 'Something went wrong';
    Get.snackbar('Error', errorMessagea.value, backgroundColor: Colors.grey, colorText: Colors.white);
  }finally{
    isLoading.value = false;
  }return false;
 }
}