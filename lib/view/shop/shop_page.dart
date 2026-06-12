import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
// import 'package:auto_risk/view/users/screens/shop/screens/shop_page2.dart';
import 'package:flutter/material.dart';

class ShopPage extends StatelessWidget {
  ShopPage({super.key});
  final List<Map<String, dynamic>> batteryElectrical = [
    {
      "image": "assets/images/car-battery.png",
      "title": "Car Battery",
      "subtitle": "Tata Green",
      "discountedPrice": 2887,
      "price": 2999,
    },
    {
      "image": "assets/images/battery-charger.jpg",
      "title": "Battery Charger",
      "subtitle": "Verilux",
      "discountedPrice": 1499,
      "price": 1599,
    },
    {
      "image": "assets/images/bike-battery.jpg",
      "title": "Bike Battery",
      "subtitle": "Yamaha",
      "discountedPrice": 8587,
      "price": 9699,
    },
    {
      "image": "assets/images/car-headlight.jpg",
      "title": "Car Headlight",
      "subtitle": "Philips",
      "discountedPrice": 1899,
      "price": 2599,
    },
    {
      "image": "assets/images/bike-headlight.jpg",
      "title": "Bike Headlight",
      "subtitle": "Philips",
      "discountedPrice": 487,
      "price": 599,
    },
    {
      "image": "assets/images/car-battery.png",
      "title": "Car Battery",
      "subtitle": "Tata Green",
      "discountedPrice": 2887,
      "price": 2999,
    },
  ];

  final List<Map<String, dynamic>> emergencyTools = [
    {
      "image": "assets/images/cable.png",
      "title": "Jumber Cables",
      "subtitle": "Jumbo Jumber",
      "discountedPrice": 887,
      "price": 999,
    },
    {
      "image": "assets/images/ropes.png",
      "title": "Tow Ropes",
      "subtitle": "Drawin Rops",
      "discountedPrice": 487,
      "price": 599,
    },
    {
      "image": "assets/images/jackie.png",
      "title": "Car Jacks",
      "subtitle": "Beta mechanical",
      "discountedPrice": 587,
      "price": 699,
    },
    {
      "image": "assets/images/punture.png",
      "title": "Puncture Repair",
      "subtitle": "AZ",
      "discountedPrice": 487,
      "price": 599,
    },
    {
      "image": "assets/images/tire-inflators.jpg",
      "title": "Tire Inflators",
      "subtitle": "Zoya",
      "discountedPrice": 487,
      "price": 599,
    },
  ];

  late final List<Map<String, dynamic>> shopItems = [
    {
      "image": "assets/images/emegency_t-tools.png",
      "title": "Emergency Tools",
      "item": emergencyTools,
    },
    {
      "image": "assets/images/battery.png",
      "title": "Battery & Electrical",
      "item": batteryElectrical,
    },
    {
      "image": "assets/images/car.png",
      "title": "Exterior & Interior",
      "item": batteryElectrical,
    },
    {
      "image": "assets/images/mechanical-parts.jpg",
      "title": "Mechanical Parts",
      "item": batteryElectrical,
    },
    {
      "image": "assets/images/first-aid.png",
      "title": "Safety & Security",
      "item": batteryElectrical,
    },
    {
      "image": "assets/images/washing.png",
      "title": "Cleaning & Maintenance",
      "item": batteryElectrical,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/ResQShop.png', width: 100),
              sh(10),
              TextField(
                decoration: InputDecoration(
                  hint: Row(
                    children: [
                      Icon(Icons.search),
                      sw(6),
                      customText(
                        text: 'Search products here',
                        fs: 14,
                        color: AppColors.primaryGrey,
                      ),
                    ],
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.primaryGrey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.primaryGrey),
                  ),
                ),
              ),
              sh(10),
              customText(
                text: 'Choose from Category',
                fw: FontWeight.bold,
                fs: 16,
              ),
              sh(10),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 5,
                  crossAxisCount: 2,
                  mainAxisExtent: 220,
                ),
                itemCount: shopItems.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) =>
                      //         // ShopPage2(itemMap: shopItems[index]["item"]),
                      //   ),
                      // );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        // border: Border.all(color: AppColors.primaryGrey),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryGrey,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.all(10),
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              // border: Border.all(color: AppColors.primaryGrey),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryGrey,
                                  blurRadius: 3,
                                ),
                              ],
                              borderRadius: BorderRadius.circular(100),
                              image: DecorationImage(
                                image: AssetImage(shopItems[index]["image"]),
                              ),
                            ),
                          ),
                          sh(8),
                          customText(text: shopItems[index]["title"]),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
