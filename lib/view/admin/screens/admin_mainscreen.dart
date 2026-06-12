import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/view/admin/screens/admin_home_screens.dart';
import 'package:auto_risk/view/admin/screens/admin_notification_page.dart';
import 'package:auto_risk/view/admin/screens/admin_payment_page.dart';
import 'package:flutter/material.dart';

class AdminMainscreen extends StatefulWidget {
  const AdminMainscreen({super.key});

  @override
  State<AdminMainscreen> createState() => _AdminMainscreenState();
}

class _AdminMainscreenState extends State<AdminMainscreen> {
  final List<Widget> pages = [
    Center(child: AdminHomeScreen()),
    Center(child: AdminPaymentPage()),
    Center(child: AdminNotificationPage()),
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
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
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/home_icon.png',
                color: selectedIndex == 0 ? AppColors.primaryBlue : Colors.grey,
                width: 32,
                height: 32,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/payment_icon.png',
                color: selectedIndex == 1 ? AppColors.primaryBlue : Colors.grey,
                width: 32,
                height: 32,
              ),
              label: 'Payment',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/icons/notifiction_icon.png',
                color: selectedIndex == 2 ? AppColors.primaryBlue : Colors.grey,
                width: 32,
                height: 32,
              ),
              label: 'Notification',
            ),
          ],
        ),
      ),
    );
  }
}
