import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/view/shop/shop_page.dart';
import 'package:auto_risk/view/user/screens/user_home_page.dart';
import 'package:auto_risk/view/user/screens/user_notifiacation.dart';
import 'package:auto_risk/view/user/screens/user_profile_page.dart';
import 'package:flutter/material.dart';

class UserMainScreen extends StatefulWidget {
  const UserMainScreen({super.key});

  @override
  State<UserMainScreen> createState() => _UserMainScreenState();
}

class _UserMainScreenState extends State<UserMainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    UserHomePage(),
    ShopPage(),
    UserNotificationPage(),
    UserProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: pages[selectedIndex]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(0, -2), // shadow upward
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          selectedItemColor: AppColors.primaryBlue,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/request_icon.png',
                color: selectedIndex == 0 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Request',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/shop_icon.png',
                color: selectedIndex == 1 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Shop',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/notifiction_icon.png',
                color: selectedIndex == 2 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Notification',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/profile_icon.png',
                color: selectedIndex == 3 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Profile',
            ),
          ],
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
