import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_homescreen.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_notification_page.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_profile_page.dart';
import 'package:flutter/material.dart';

class MechanicMainscreen extends StatefulWidget {
  const MechanicMainscreen({super.key});

  @override
  State<MechanicMainscreen> createState() => _MechanicMainscreenState();
}

class _MechanicMainscreenState extends State<MechanicMainscreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    MechanicHomescreen(),
    MechanicNotificationPage(),
    MechanicProfilePage(),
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
                'assets/icons/home_icon.png',
                color: selectedIndex == 0 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/notifiction_icon.png',
                color: selectedIndex == 1 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Notification',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/profile_icon.png',
                color: selectedIndex == 2 ? AppColors.primaryBlue : Colors.grey,
                height: 32,
                width: 32,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
