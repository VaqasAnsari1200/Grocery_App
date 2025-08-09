import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/resources/routes/routes_name.dart';
import 'package:news_app/services/repository/home_reporitory.dart';
import 'package:news_app/view/auth/constant_controler.dart';
import 'package:news_app/view/auth/mobile_login_screen.dart';
import 'package:news_app/view/screens/product_screen.dart';
import 'package:news_app/view/screens/splash_screen.dart';
import 'package:news_app/view_model/home_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ConstantController controller = Get.put(ConstantController());
  HomeController   homeController = Get.put(HomeController());
  @override
  void initState() {
    super.initState();
    homeController.getHomeApi();
    controller.getConstant();
  }
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: ()  async{
        homeController.getHomeApi();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Categories',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black54),),
          actions: [
            ElevatedButton(onPressed: () {
              homeController.getHomeApi();
            }, child: Text("call api"))
          ],
        ),
        body: Column(crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            // Expanded(
            //   child: FutureBuilder(future: HomeReporitory.getHomeApi(), builder: (context, snapshot) {
            //     if(snapshot.hasData){
            //       var data = snapshot.data;
            //       return Column(
            //         children: [
            //             for(int i=0;i<data!.category!.length;i++)
            //               ListTile(
            //                 title: Text(data!.category![i].product![0].name.toString()),
            //                 leading: Text(data.category![i].product![0].sKU![0].size.toString()),
            //               )
            //         ]
            //       );
            //     }else{
            //       return Text(snapshot.error.toString());
            //     }
            //   },),
            // )

            Obx((){
              if(homeController.isLoading.value){
                return Center(child: CircularProgressIndicator());
              }else if(homeController.productList.value!.category!.isEmpty){
                return Center(child: Text('No Product Available is List'),);
              }else{
                return Column(
                  children: [
                ListView.builder(
                  shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: homeController.productList.value!.category!.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: (){
                          Get.toNamed(RoutesName.productScreen,arguments: index);
                         // Get.to(()=>ProductScreen(index: index,));
                        },
                        child: Card(
                            child: Container(decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [Colors.blue.shade100,Colors.grey.shade100]),
                              borderRadius: BorderRadius.circular(10),
                            ),
                              height: 50,
                            child: Center(child: Text(homeController.productList.value!.category![index].name.toString(),
                            style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.grey),
                            ),
                            ),)
                        ),
                      ),
                    );
                    // return ListTile(
                    //   title: Text(homeController.productList[index].category![index].name.toString()),
                    //   leading: Text(homeController.productList[index].category![index].id.toString()),
                    // );
                  },),
                    SizedBox(height: MediaQuery.of(context).size.height*0.08,),
                    ElevatedButton(style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.green.shade100
                    ),
                        onPressed: ()async{
                      var sharedPref = await SharedPreferences.getInstance();
                      sharedPref.setBool(SplashScreenState.KEYLOGIN, false);
                      Get.off(()=>MobileLoginScreen());
                        }, child: Text('Logout')),
                ],);
              }
            }),
           SizedBox(height: MediaQuery.of(context).size.height*0.03,),


            // Expanded(
            //   child: Obx((){
            //     return Text('${controller.constant['maxDiscount'] ?? 'Loading...'}');
            //   }),
            // ),
            // IconButton(onPressed: (){
            //   controller.getConstant();
            //   print(controller.constant);
            // }, icon: Text('ADddddddd'))
        ],),
      ),
    );
  }
}
