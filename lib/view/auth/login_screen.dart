import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:news_app/resources/components/round_button_widget.dart';
import 'package:news_app/view_model/login_controller.dart';

import '../../utils/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextFormField(
                controller: loginController.emailController.value,
                validator: (value){
                  if(value!.isEmpty){
                    Utils.snackBar('Email', 'Enter Email');
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Enter Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: loginController.passwordController.value,
                validator: (value){
                  if(value!.isEmpty){
                    Utils.snackBar('Password', 'Enter Password');
                  }
                },
                decoration: InputDecoration(
                    hintText: 'Enter Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    )
                ),
              ),
              SizedBox(height: 20,),
              RoundButtonWidget(title: 'Login',textStyle: TextStyle(fontSize: 20),callback: (){
              loginController.getLoginApi();
              },
              )

            ],
          ),
        ),
      ),
    );
  }
}
