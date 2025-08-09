import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController{

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  RxBool isLoading = true.obs;



  void getLoginApi(){
  final reponse = http.post(Uri.parse('https://api.rezood.com/api/auth/login/otp'));
  }
}