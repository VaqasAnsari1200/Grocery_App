import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/resources/components/round_button_widget.dart';
import 'package:news_app/view_model/mobile_login_controller.dart';
import 'package:news_app/view/auth/otp_verification_screen.dart';

import '../../utils/utils.dart';

class MobileLoginScreen extends StatefulWidget {
  const MobileLoginScreen({super.key});

  @override
  State<MobileLoginScreen> createState() => _MobileLoginScreenState();
}

class _MobileLoginScreenState extends State<MobileLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  MobileLoginController mobileLoginController = Get.put(MobileLoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login with Mobile'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(alignment: Alignment.bottomLeft,
                  child: Text('Enter Your Mobile Number : ')),
              SizedBox(height: 10,),
              TextFormField(
                keyboardType: TextInputType.number,
               // minLines: 1,
               // maxLines: 10,
                maxLength: 10,
                controller: mobileLoginController.numberController.value,
                validator: (value){
                  if(value!.isEmpty){
                 return 'Enter Number';
                  }else if(value.length<10){
                    return "Enter Valid Number";
                  }return null;
                },
                decoration: InputDecoration(
                    hintText: 'Enter Mobile Number',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                ),
              ),
              SizedBox(height: 20,),
              RoundButtonWidget(title: 'Continue',textStyle: TextStyle(fontSize: 18),callback: ()async{
                if(_formKey.currentState!.validate()){
                bool success = await  mobileLoginController.loginApi();
                  if(success){
                    Get.to(OtpVerificationScreen());
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('OTP has been sent')));
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter Valid Number')));
                  }
                }
              },)
          ],),
        ),
      ),
    );
  }
}
