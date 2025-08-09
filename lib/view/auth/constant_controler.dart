

import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ConstantController extends GetxController{
  var isLoading = false.obs;
  var constant = {}.obs;

  Future<void> getConstant () async {
    isLoading.value=true;
    try{
      final response =await http.get(Uri.parse('https://api.rezood.com/api/user/constant'),
      headers: {
       "Authorization" : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEyOTY1LCJ1c2VyUm9sZSI6IlVTRVIiLCJpYXQiOjE3NTQzMDA4NzcsImV4cCI6MTc1NDMwNDQ3N30._6mEC0FBDB4CKk7BQPLS6CGLzUaQ-ljcLwrcfPYD2h0",
        "x-refresh-token" : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEyOTY1LCJpYXQiOjE3NTQzMDA4NzcsImV4cCI6MTc1Njg5Mjg3N30.AxesKdHzj8vi7oOVjOroagrK0WNhOwAs-LiQd-btZbg"
      }
      );
      if(response.statusCode==200){
        final data = jsonDecode(response.body);
        constant.value= data['constant'];
      }
    }catch(e){
      throw Exception('Error $e');
    }finally{
      isLoading.value=false;
    }
  }
}