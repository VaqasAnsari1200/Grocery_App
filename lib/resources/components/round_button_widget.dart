import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../colors/app_color.dart';

class RoundButtonWidget extends StatelessWidget {
  final double? height,width;
  final String title;
  final Color? bgColor, textColor;
  final VoidCallback? callback;
  final TextStyle? textStyle;


  RoundButtonWidget(
  {
    this.height=50,
    this.width,
   required this.title,
    this.bgColor=AppColor.buttonColor,
    this.textColor,
    this.callback,
    this.textStyle,

}
  ); // RoundButtonWidget({super.key})

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: callback,
      child: Container(height: height,width: width,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text(title,style: textStyle??(TextStyle(color: textColor)),),),
      ),
    );
  }
}
