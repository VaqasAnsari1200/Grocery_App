

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class RefreshToken{

  Future Refreshtokenfunction()async{

    try{
      final response = await http.post(Uri.parse('https://api.rezood.com/api/auth/refresh-token'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEzMjEwLCJpYXQiOjE3NTQyODM5NzgsImV4cCI6MTc1Njg3NTk3OH0.B1lSLKgRyq05KC06qhrEV83p8Ro7JxD9Ed78vOu6p00"
      })
      );
      if(response.statusCode==200){
     final data = jsonDecode(response.body);

     //Save the access token in shared preferences
     final pref = await SharedPreferences.getInstance();
     await pref.setString("token", data['accessToken']);
     var tokens = '${data['accessToken']}';
     return true;
      }
    }catch (e){
return  'Failed to refresh token';
    }
  }
}