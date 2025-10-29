import 'package:flutter/material.dart';

import '../../widgets/uiHelper.dart';

class PrintScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _PrintScreen();
  }

}
class _PrintScreen extends State<PrintScreen>{
  @override
  TextEditingController searchController = TextEditingController();
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0XFFFBF0CE),
       body:SafeArea(
        top: true,
         child: SingleChildScrollView(
           physics: BouncingScrollPhysics(),
           child: Column(
             children: [
               SizedBox(height: 7,),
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
             height: 30,
           ),
           UIHelper.customText(
               text: "Print Store",
               color: Colors.black,
               fontWeight: FontWeight.bold,
               fontsize: 32),
           UIHelper.customText(
               text: "Blinkit ensures secure prints at every stage",
               color: Color(0XFF9C9C9C),
               fontWeight: FontWeight.bold,
               fontsize: 14),
           SizedBox(
             height: 40,
           ),
           Stack(children: [
             Container(
               height: 180,
               width: 361,
               decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(5),
                   color: Colors.white),
               child: Column(
                 children: [
                   SizedBox(
                     height: 20,
                   ),
                   Row(
                     children: [
                       SizedBox(
                         width: 20,
                       ),
                       UIHelper.customText(
                           text: "Documents",
                           color: Colors.black,
                           fontWeight: FontWeight.bold,
                           fontsize: 14)
                     ],
                   ),
                   SizedBox(
                     height: 2,
                   ),
                   Row(
                     children: [
                       SizedBox(
                         width: 20,
                       ),
                       UIHelper.customImage(img: "star.png"),
                       SizedBox(
                         width: 7,
                       ),
                       UIHelper.customText(
                           text: "Price starting at rs 3/page",
                           color: Color(0XFF9C9C9C),
                           fontWeight: FontWeight.normal,
                           fontsize: 15)
                     ],
                   ),
                   Row(
                     children: [
                       SizedBox(
                         width: 20,
                       ),
                       UIHelper.customImage(img: "star.png"),
                       SizedBox(
                         width: 7,
                       ),
                       UIHelper.customText(
                           text: "Paper quality: 70 GSM",
                           color: Color(0XFF9C9C9C),
                           fontWeight: FontWeight.normal,
                           fontsize: 15)
                     ],
                   ),
                   Row(
                     children: [
                       SizedBox(
                         width: 20,
                       ),
                       UIHelper.customImage(img: "star.png"),
                       SizedBox(
                         width: 7,
                       ),
                       UIHelper.customText(
                           text: "Single side prints",
                           color: Color(0XFF9C9C9C),
                           fontWeight: FontWeight.normal,
                           fontsize: 15)
                     ],
                   ),
                   SizedBox(
                     height: 10,
                   ),
                   Row(
                     children: [
                       SizedBox(
                         width: 20,
                       ),
                       SizedBox(
                         height: 40,
                         width: 125,
                         child: ElevatedButton(
                             onPressed: () {},
                             style: ElevatedButton.styleFrom(
                                 backgroundColor: Color(0XFF27AF34),
                                 shape: RoundedRectangleBorder(
                                     borderRadius: BorderRadius.circular(5))),
                             child: Text(
                               "Upload Files",
                               style: TextStyle(
                                   fontSize: 13, color: Colors.white),
                             )),
                       )
                     ],
                   )
                 ],
               ),
             ),
             Positioned(
               child: UIHelper.customImage(img: "document.png"),
               right: 20,
               bottom: 40,
             )




             ],
           ),
         ]
      ),
       ),
       ),
    );
  }
}