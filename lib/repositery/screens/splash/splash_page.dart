import 'dart:async';

import 'package:blinket_ui_projects/domian/constants/appColors.dart';
import 'package:blinket_ui_projects/main.dart';
import 'package:blinket_ui_projects/repositery/screens/login/login_page.dart';
import 'package:blinket_ui_projects/repositery/widgets/uiHelper.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _SplashPage();


}
class _SplashPage extends State<SplashPage>{
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginpage()));
    });

  }
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: AppColor.scaffoldBackground,
        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UIHelper.customImage(img: "image 1 (1).png"),

            ],
          ),
        ),
      );
  }
}