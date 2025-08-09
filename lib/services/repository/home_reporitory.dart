
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/model/home_model.dart';
import 'package:news_app/services/app_url.dart';

class HomeReporitory {


   Future<HomeModel?> getHomeApi() async {
   try{
     final response = await http.get(Uri.parse(AppUrl.homeApi));
     if (response.statusCode == 200) {
       final Map<String, dynamic> data = jsonDecode(response.body);
       return HomeModel.fromJson(data);
     } else {
       print('API Error: ${response.statusCode} - ${response.body}');
     }
   }catch(e){
     print('Exception in getHomeApi: $e');
   }
  }

}