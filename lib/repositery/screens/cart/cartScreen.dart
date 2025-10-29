import 'package:blinket_ui_projects/repositery/widgets/uiHelper.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget{
  @override
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:SafeArea(
          top: true,
          child: SingleChildScrollView(
            physics:BouncingScrollPhysics() ,
            child: Column(
              children: [
                SizedBox(height: 8,),
                Stack(
                  children: [
                    Container(
                      height: 190,
                      width: double.infinity,
                      color: Color(0XFFF7CB45),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 30,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                              ),
                              UIHelper.customText(
                                  text: "Blinkit in",
                                  color: Color(0XFF000000),
                                  fontWeight: FontWeight.bold,
                                  fontsize: 15,
                                  fontfamily: "bold",),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                              ),
                              UIHelper.customText(
                                  text: "16 minutes",
                                  color: Color(0XFF000000),
                                  fontWeight: FontWeight.bold,
                                  fontsize: 20,
                                  fontfamily: "bold")
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                              ),
                              UIHelper.customText(
                                  text: "HOME ",
                                  color: Color(0XFF000000),
                                  fontWeight: FontWeight.bold,
                                  fontsize: 14),
                              UIHelper.customText(
                                  text: "- Ahmad Wais, Afghanistan, Kabul ",
                                  color: Color(0XFF000000),
                                  fontWeight: FontWeight.bold,
                                  fontsize: 14)
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 20,
                      bottom: 112,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                    Positioned(
                        bottom: 30,
                        left: 5,
                        child: UIHelper.CustomTextField(controller: searchController))
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                UIHelper.customImage(img: "cart.png"),
                SizedBox(
                  height: 20,
                ),
                UIHelper.customText(
                    text: "Reordering will be easy",
                    color: Color(0XFF000000),
                    fontWeight: FontWeight.bold,
                    fontsize: 16,
                    fontfamily: "bold"),
                UIHelper.customText(
                  text: "Items you order will show up here so you can buy",
                  color: Color(0XFF000000),
                  fontWeight: FontWeight.bold,
                  fontsize: 12,
                ),
                UIHelper.customText(
                  text: "them again easily.",
                  color: Color(0XFF000000),
                  fontWeight: FontWeight.bold,
                  fontsize: 12,
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 20,
                    ),
                    UIHelper.customText(
                        text: "Bestsellers",
                        color: Color(0XFF000000),
                        fontWeight: FontWeight.bold,
                        fontsize: 16,
                        fontfamily: "bold")
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "milk.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child:Column(
                              children: [
                                UIHelper.CustomButton(() {}),
                              ],
                            )
                          ),

                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "potato.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child: UIHelper.CustomButton(() {}),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "tomato.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child: UIHelper.CustomButton(() {}),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "milk.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child: UIHelper.CustomButton(() {}),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "potato.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child: UIHelper.CustomButton(() {}),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Stack(
                        children: [
                          UIHelper.customImage(img: "milk.png"),
                          Padding(
                            padding: EdgeInsets.only(top: 95, left: 65),
                            child: UIHelper.CustomButton(() {}),
                          )
                        ],
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }


}
