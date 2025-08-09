import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/services/app_url.dart';
import 'package:news_app/view_model/home_controller.dart';

class ProductScreen extends StatefulWidget {
  final int index;
   ProductScreen({super.key,required this.index});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
backgroundColor: Colors.green.withOpacity(0.2),
        title: Text(controller.productList.value!.category![widget.index].name.toString()),
      ),
      body: Container(color: Colors.green.withOpacity(0.2),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            Expanded(
              child: Obx((){
                if(controller.isLoading.value){
                  return Center(child: CircularProgressIndicator(),);
                }else if (controller.productList.value!.category![widget.index].product!.isEmpty){
                  return Text(' No Products are available now');
                }else{
                  return ListView.builder(itemCount: controller.productList.value!.category![widget.index].product!.length,
                    itemBuilder: (context, index) {
                    var product = controller.productList.value!.category![widget.index].product![index];
                    return InkWell(
                      onTap: (){
                        openBottomSheet(index);
                      },
                      child: Card(
                        child: Container(color: Colors.green.shade100,
                          child: ListTile(
                            title: Text(product.name.toString(),style: TextStyle(fontSize: 18)),
                            trailing: Text(product.status.toString(),style: TextStyle(fontSize: 15,color: Colors.green),),
                          ),
                        ),
                      ),
                    );
                  },);
                }
              }),
            )
          ],),
        ),
      ),
    );
  }

  void openBottomSheet(int productIndex) async{
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
      return Container(height: 400,width: MediaQuery.of(context).size.width*1,
          decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
        color: Colors.grey.shade300,
      ),
      child: SingleChildScrollView(
        child: Column(children: [
          Obx((){
            if(controller.isLoading.value){
              return Center(child: CircularProgressIndicator(),);
            }else{
              var product = controller.productList.value!.category![widget.index].product![productIndex];
              var skuList = product.sKU;
              return ListView.builder(
                shrinkWrap: true,
                itemCount: controller.productList.value!.category![widget.index].product![productIndex].sKU!.length,
                itemBuilder: (context, skuIndex) {
                  var imgPath = skuList![skuIndex].images![0];
                return Padding(
                  padding: const EdgeInsets.only(top: 10,left: 12),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     Container(
                       decoration: BoxDecoration(
                         border: Border(
                           bottom: BorderSide(
                             color: Colors.red.shade300,
                             width: 1.0,
                           )
                         )
                       ),
                       child:  Text(product.name.toString(),style: TextStyle(fontSize: 20),),
                     ),
                      SizedBox(height: 5,),
                      ListTile(
                        leading: CircleAvatar(radius: 25,
                          backgroundImage: NetworkImage("https://api.rezood.com$imgPath"),),
                        title: Text('Size: ${skuList[skuIndex].size.toString()}',style: TextStyle(fontSize: 20),),
                        subtitle: Text('Price ₹: ${skuList[skuIndex].mrp.toString()}',style: TextStyle(fontSize: 18),),
                        trailing: Text('Discount : ₹${skuList[skuIndex].discount.toString()}',style: TextStyle(fontSize: 18),),
                        //   leading: CircleAvatar(child: Image(image: NetworkImage("https://api.rezood.com$imgPath",),fit: BoxFit.cover,)),
                      ),
                  ],)
                );

              },);
            }
          }),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade300,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
              onPressed: (){
            Get.back();
          }, child: Text('Close',style: TextStyle(color: Colors.white),)),
        ],),
      )
      );
    },);
  }
}
