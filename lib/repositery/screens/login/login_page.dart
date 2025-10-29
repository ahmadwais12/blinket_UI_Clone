import 'package:blinket_ui_projects/repositery/screens/login/loginPage.dart';
import 'package:blinket_ui_projects/repositery/widgets/uiHelper.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Loginpage();
  }
}

class _Loginpage extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Positioned(
          height: double.infinity,
          width: double.infinity,
          child: Column(
            children: [
              UIHelper.customImage(img: "Blinkit Onboarding Screen.png"),
              SizedBox(height: 10),
              UIHelper.customImage(img: "image 10.png"),
              SizedBox(height: 10),
              UIHelper.customText(
                text: "India's last minute app",
                color: Color(0xff000000),
                fontWeight: FontWeight.bold,
                fontsize: 20,
                fontfamily: "bold",
              ),
              SizedBox(height: 10),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Container(
                  width: 320,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFF),
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        UIHelper.customText(
                          text: "Ahmad Wais",
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontsize: 14,
                          fontfamily: "regular",
                        ),
                        SizedBox(height: 4),
                        UIHelper.customText(
                          text: "07764xxxxx",
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontsize: 14,
                          fontfamily: "bold",
                        ),
                        SizedBox(height: 4),
                        SizedBox(
                          width: 280,
                          height: 45,
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor:Colors.red,
                                shape: RoundedRectangleBorder(
                                  borderRadius:BorderRadius.circular(10),

                                )
                              ),
                              onPressed: () {
                                Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginPage()));
                              },
                             child: Row(
                               mainAxisAlignment: MainAxisAlignment.center,
                               children: [
                                 Center(
                                   child: UIHelper.customText(text: "Login With ", color:Color(0XFFFFFFFF), fontWeight:FontWeight.bold, fontsize:14,fontfamily: "bold"),
                                 ),
                                 SizedBox(width: 4,),
                                 UIHelper.customImage(img: "image 9.png"),

                               ],
                             )),
                        ),
                         SizedBox(height:4,),
                         UIHelper.customText(text: "Access your saved addresses from Zomato automatically", color:Color(0XFF9C9C9C), fontWeight:FontWeight.normal, fontsize:10),
                        SizedBox(height: 8,),
                        UIHelper.customText(text: "Or login with phone number", color:Color(0XFF269237), fontWeight:FontWeight.normal, fontsize:14),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
