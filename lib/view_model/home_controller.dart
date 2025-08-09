
import 'package:get/get.dart';
import 'package:news_app/model/home_model.dart';
import 'package:news_app/services/repository/home_reporitory.dart';

class HomeController extends GetxController{
  final _homeReporitory = HomeReporitory();
  //final Rx<HomeModel?> productList = Rx<HomeModel?>(null);
  var productList = Rxn<HomeModel>();
  RxBool isLoading = true.obs;

  void getHomeApi()async{
    try{
      isLoading.value= true;
      final response = await _homeReporitory.getHomeApi();
      productList.value = response;
     // print("Products loaded: ${productList.value?.category}");
    }catch(e){
      print('Errorrr : $e');
    }finally{
      isLoading.value=false;
    }
  }

}