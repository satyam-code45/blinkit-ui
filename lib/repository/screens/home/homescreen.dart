import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  final List<Map<String, String>> data = [
    {"img": "image 50.png", "text": "Lights, Diyas \n & Candles"},
    {"img": "image 51.png", "text": "Diwali \n Gifts"},
    {"img": "image 52.png", "text": "Appliances  \n & Gadgets"},
    {"img": "image 53.png", "text": "Home \n & Living"}
  ];
  final List<Map<String, String>> categroy = [
    {"img": "image 54.png", "text": "Golden Glass\n Wooden Lid Candle (Oudh)"},
    {"img": "image 57.png", "text": "Royal Gulab Jamun\n By Bikano"},
    {"img": "image 63.png", "text": "Golden Glass\n Wooden Lid Candle (Oudh)"},
  ];
  final List<Map<String, String>> grocerykitchen = [
    {"img": "image 41.png", "text": "Vegetables & \nFruits"},
    {"img": "image 42.png", "text": "Atta, Dal & \nRice"},
    {"img": "image 43.png", "text": "Oil, Ghee & \nMasala"},
    {"img": "image 44 (1).png", "text": "Dairy, Bread & \nMilk"},
    {"img": "image 45 (1).png", "text": "Biscuits & \nBakery"}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(
      children: [
        Stack(
          children: [
            Container(
              height: 190,
              width: double.infinity,
              color: const Color(0XFFEC0505),
              child: Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      UiHelper.customText(
                          text: "Blinkit in",
                          color: const Color(0XFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          fontFamily: "bold"),
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      UiHelper.customText(
                          text: "16 minutes",
                          color: const Color(0XFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFamily: "bold")
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                      ),
                      UiHelper.customText(
                          text: "HOME ",
                          color: const Color(0XFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          fontSize: 14),
                      UiHelper.customText(
                          text: "- Satyam, Silao, Nalanda, Bihar",
                          color: const Color(0XFFFFFFFF),
                          fontWeight: FontWeight.bold,
                          fontSize: 14)
                    ],
                  ),
                ],
              ),
            ),
            const Positioned(
              right: 20,
              bottom: 100,
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Colors.black,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
            Positioned(
                bottom: 30,
                left: 20,
                child: UiHelper.customTextField(controller: searchController))
          ],
        ),
        Container(
          height: 1,
          width: double.infinity,
          color: Colors.white,
        ),
        Container(
          height: 196,
          width: double.infinity,
          color: const Color(0XFFEC0505),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 30,
                    child: UiHelper.customImage(img: "image 60.png"),
                  ),
                  const SizedBox(width: 5),
                  SizedBox(
                    width: 25,
                    child: UiHelper.customImage(img: "image 55.png"),
                  ),
                  const SizedBox(width: 8),
                  UiHelper.customText(
                      text: "Mega Diwali Sale",
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      fontFamily: "bold"),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 25,
                    child: UiHelper.customImage(img: "image 55.png"),
                  ),
                  const SizedBox(width: 5),
                  SizedBox(
                    width: 30,
                    child: UiHelper.customImage(img: "image 61.png"),
                  ),
                ],
              ),
              SizedBox(
                height: 130,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(
                            left: 5, right: 5, top: 1, bottom: 1),
                        child: Container(
                          height: 108,
                          width: 86,
                          decoration: BoxDecoration(
                              color: const Color(0XFFEAD3D3),
                              borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            children: [
                              const SizedBox(height: 4),
                              UiHelper.customText(
                                  text: data[index]["text"].toString(),
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 2),
                              Expanded(
                                child: UiHelper.customImage(
                                    img: data[index]["img"].toString()),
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
        SizedBox(
          height: 200,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        clipBehavior: Clip.antiAlias,
                        height: 100,
                        width: 93,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: UiHelper.customImage(
                            img: categroy[index]["img"].toString()),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: UiHelper.customText(
                          text: categroy[index]["text"].toString(),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 8,
                          textAlign: TextAlign.left,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 40),
                      child: Row(
                        children: [
                          UiHelper.customImage(img: "timer 4.png"),
                          UiHelper.customText(
                              text: "16 MINS",
                              color: const Color(0XFF9C9C9C),
                              fontWeight: FontWeight.normal,
                              fontSize: 10)
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 60),
                      child: Row(
                        children: [
                          UiHelper.customImage(img: "image 50 (1).png"),
                          UiHelper.customText(
                              text: "79",
                              color: const Color(0XFF9C9C9C),
                              fontWeight: FontWeight.bold,
                              fontSize: 15)
                        ],
                      ),
                    )
                  ],
                );
              },
              itemCount: categroy.length,
              scrollDirection: Axis.horizontal,
            ),
          ),
        ),
        Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            UiHelper.customText(
                text: "Grocery & Kitchen",
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                fontFamily: "bold")
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: 120,
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Container(
                        height: 74,
                        width: 71,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0XFFD9EBEB)),
                        child: UiHelper.customImage(
                            img: grocerykitchen[index]["img"].toString()),
                      ),
                    ),
                    UiHelper.customText(
                        text: grocerykitchen[index]["text"].toString(),
                        color: Colors.black,
                        fontWeight: FontWeight.normal,
                        fontSize: 10,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis)
                  ],
                );
              },
              itemCount: grocerykitchen.length,
              scrollDirection: Axis.horizontal,
            ),
          ),
        ),
      ],
    ))));
  }
}
