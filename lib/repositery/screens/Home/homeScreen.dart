
import 'package:flutter/material.dart';
import '../../widgets/uiHelper.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> data = [
    {"img": "image 50.png", "text": "Lights, Diyas \n & Candles"},
    {"img": "image 51.png", "text": "Diwali \n Gifts"},
    {"img": "image 52.png", "text": "Appliances  \n & Gadgets"},
    {"img": "image 53.png", "text": "Home \n & Living"},
  ];

  final List<Map<String, String>> category = [
    {"img": "image 54.png", "text": "Golden Glass\n Wooden Lid Candle (Oudh)"},
    {"img": "image 57.png", "text": "Royal Gulab Jamun\n By Bikano"},
    {"img": "image 63.png", "text": "Golden Glass\n Wooden Lid Candle (Oudh)"},
  ];

  final List<Map<String, String>> grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables & \nFruits"},
    {"img": "image 42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image 43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image 44 (1).png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image 45 (1).png", "text": "Biscuits & \nBakery"},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              //  Header
              Stack(
                children: [
                  Container(
                    height: 190,
                    width: double.infinity,
                    color: const Color(0XFFEC0505),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, top: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIHelper.customText(
                            text: "Blinkit in",
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontsize: 15,
                            fontfamily: "bold",
                          ),
                          const SizedBox(height: 5),
                          UIHelper.customText(
                            text: "16 minutes",
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontsize: 20,
                            fontfamily: "bold",
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              UIHelper.customText(
                                text: "HOME ",
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontsize: 14,
                              ),
                              Expanded(
                                child: UIHelper.customText(
                                  text:
                                  "- Ahmad Wais, Afghanistan, Kabul",
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontsize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    right: 20,
                    bottom: 110,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.black,
                      child: Icon(Icons.person, color: Colors.white, size: 20),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 20,
                    right: 20,
                    child:
                    UIHelper.CustomTextField(controller: searchController),
                  ),
                ],
              ),

              //  Mega Diwali Sale Section (Fixed Height Removed)
              Container(
                height: 196,
                width: double.infinity,
                color: const Color(0XFFEC0505),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //  Wrap Row in SingleChildScrollView
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(width: 10),
                          UIHelper.customImage(img: "image 60.png"),
                          const SizedBox(width: 10),
                          UIHelper.customImage(img: "image 55.png"),
                          const SizedBox(width: 10),
                          UIHelper.customText(
                            text: "Mega Diwali Sale",
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontsize: 20,
                            fontfamily: "bold",
                          ),
                          const SizedBox(width: 10),
                          UIHelper.customImage(img: "image 55.png"),
                          const SizedBox(width: 10),
                          UIHelper.customImage(img: "image 61.png"),
                          const SizedBox(width: 10),
                        ],
                      ),
                    ),

                    // Horizontal list below
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: ListView.builder(
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                              child: Container(
                                height: 108,
                                width: 86,
                                decoration: BoxDecoration(
                                  color: const Color(0XFFEAD3D3),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    UIHelper.customImage(
                                      img: data[index]["img"].toString(),
                                    ),
                                    const SizedBox(height: 5),
                                    UIHelper.customText(
                                      text: data[index]["text"].toString(),
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontsize: 10,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          itemCount: data.length,
                          scrollDirection: Axis.horizontal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Category Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: SizedBox(
                  height: 240,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: category.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12)),
                              child: UIHelper.customImage(
                                img: category[index]["img"].toString(),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: UIHelper.customText(
                                text: category[index]["text"].toString(),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontsize: 10,
                              ),
                            ),
                            Row(
                              children: [
                                UIHelper.customImage(img: "timer 4.png"),
                                UIHelper.customText(
                                  text: "16 MINS",
                                  color: const Color(0XFF9C9C9C),
                                  fontWeight: FontWeight.normal,
                                  fontsize: 10,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                UIHelper.customImage(img: "image 50 (1).png"),
                                UIHelper.customText(
                                  text: "79",
                                  color: const Color(0XFF9C9C9C),
                                  fontWeight: FontWeight.bold,
                                  fontsize: 15,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 15),

              //  Grocery & Kitchen
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: UIHelper.customText(
                  text: "Grocery & Kitchen",
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontsize: 16,
                  fontfamily: "bold",
                ),
              ),
              SizedBox(
                height: 130,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: grocerykitchen.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          height: 78,
                          width: 71,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0XFFD9EBEB),
                          ),
                          child: UIHelper.customImage(
                            img: grocerykitchen[index]["img"].toString(),
                          ),
                        ),
                        const SizedBox(height: 5),
                        UIHelper.customText(
                          text: grocerykitchen[index]["text"].toString(),
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          fontsize: 10,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

