import 'package:flutter/material.dart';
import '../../widgets/uiHelper.dart';

class CategoryScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CategoryScreen();
}

class _CategoryScreen extends State<CategoryScreen> {
  TextEditingController searchController = TextEditingController();

  var grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables & \nFruits"},
    {"img": "image 42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image 43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image 44 (1).png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image 45 (1).png", "text": "Biscuits & \nBakery"},
  ];

  var secondgrocery = [
    {"img": "image 21.png", "text": "Dry Fruits &\n Cereals"},
    {"img": "image 22.png", "text": "Kitchen &\n Appliances"},
    {"img": "image 23.png", "text": "Tea & \nCoffees"},
    {"img": "image 24.png", "text": "Ice Creams & \nmuch more"},
    {"img": "image 25.png", "text": "Noodles & \nPacket Food"},
  ];

  var snacksanddrinks = [
    {"img": "image 31.png", "text": "Chips &\n Namkeens"},
    {"img": "image 32.png", "text": "Sweets & \nChocolates"},
    {"img": "image 33.png", "text": "Drinks & \nJuices"},
    {"img": "image 34.png", "text": "Sauces &\n Spreads"},
    {"img": "image 35.png", "text": "Beauty &\n Cosmetics"},
  ];

  var household = [
    {"img": "image 36.png","text": "Dry Fruits &\n Cereals"},
    {"img": "image 37.png","text": "Dry Fruits &\n Cereals"},
    {"img": "image 38.png","text": "Dry Fruits &\n Cereals"},
    {"img": "image 39.png","text": "Dry Fruits &\n Cereals"},
    {"img": "image 40.png","text": "Dry Fruits &\n Cereals"},
  ];

  @override
  Widget build(BuildContext context) {
    // MediaQuery for responsive layout
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final isTablet = width > 600;

    double boxSize = isTablet ? 120 : 78;
    double textSize = isTablet ? 16 : 12;
    double titleSize = isTablet ? 18 : 14;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Stack(
                children: [
                  Container(
                    height: isTablet ? 230 : 190,
                    width: double.infinity,
                    color: const Color(0XFFF7CB45),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: isTablet ? 40 : 30),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: UIHelper.customText(
                            text: "Blinkit in",
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontsize: isTablet ? 20 : 15,
                            fontfamily: "bold",
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: UIHelper.customText(
                            text: "16 minutes",
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontsize: isTablet ? 26 : 20,
                            fontfamily: "bold",
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            children: [
                              UIHelper.customText(
                                  text: "HOME ",
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontsize: isTablet ? 18 : 14),
                              UIHelper.customText(
                                  text: "- Ahmad Wais, Afghanistan, Kabul ",
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontsize: isTablet ? 18 : 14),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 20,
                    bottom: isTablet ? 130 : 112,
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        color: Colors.black,
                        size: 22,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30,
                    left: 10,
                    right: 10,
                    child: UIHelper.CustomTextField(controller: searchController),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              _buildSectionTitle("Grocery and Kitchen", titleSize),
              _buildHorizontalList(grocerykitchen, boxSize, textSize),

              _buildHorizontalList(secondgrocery, boxSize, textSize),

              _buildSectionTitle("Snacks & Drinks", titleSize),
              _buildHorizontalList(snacksanddrinks, boxSize, textSize),

              _buildSectionTitle("Household Essentials", titleSize),
              _buildHorizontalList(household, boxSize, textSize, hasText: true),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for section title
  Widget _buildSectionTitle(String title, double titleSize) {
    return Padding(
      padding: const EdgeInsets.only(left: 13, top: 8, bottom: 5),
      child: UIHelper.customText(
        text: title,
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontsize: titleSize,
        fontfamily: 'Bold',
      ),
    );
  }

  // Helper widget for horizontal list
  Widget _buildHorizontalList(List<Map<String, String>> list, double boxSize, double textSize, {bool hasText = true}) {
    return SizedBox(
      height: boxSize + (hasText ? 60 : 30),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: boxSize,
                  height: boxSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: const Color(0XFFD9EBEB),
                  ),
                  child: UIHelper.customImage(img: list[index]['img'].toString()),
                ),
              ),
              if (hasText)
                UIHelper.customText(
                  text: list[index]['text'].toString(),
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                  fontsize: textSize,
                ),
            ],
          );
        },
      ),
    );
  }
}
