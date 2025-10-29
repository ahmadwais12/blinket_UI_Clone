import 'package:blinket_ui_projects/repositery/screens/Home/homeScreen.dart';
import 'package:blinket_ui_projects/repositery/screens/cart/cartScreen.dart';
import 'package:blinket_ui_projects/repositery/screens/categroy/categoryScreen.dart';
import 'package:blinket_ui_projects/repositery/screens/print/printscreen.dart';
import 'package:blinket_ui_projects/repositery/widgets/uiHelper.dart';
import 'package:flutter/material.dart';

class BottomNavScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _BottomNavScreen();
  }
}

class _BottomNavScreen extends State<BottomNavScreen> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    CartScreen(),
    CategoryScreen(),
    PrintScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index:currentIndex,
        children:pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: UIHelper.customImage(img: "home 1.png"),label: "Home"),
          BottomNavigationBarItem(
            icon: UIHelper.customImage(img: "shopping-bag 1.png"),
            label:"Cart"
          ),
          BottomNavigationBarItem(
            icon: UIHelper.customImage(img: "category 1.png"),
            label:"Category",
          ),
          BottomNavigationBarItem(
            icon: UIHelper.customImage(img: "printer 1.png"),
            label:"Print",
          ),
        ],
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index){

          setState(() {
            currentIndex=index;
          });
        },
      ),
    );
  }
}
