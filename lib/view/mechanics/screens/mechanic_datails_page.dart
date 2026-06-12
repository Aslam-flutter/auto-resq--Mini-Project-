import 'dart:ui';

import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/auth/login_screen.dart';
import 'package:auto_risk/view/mechanics/screens/edit_mechanic_details.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_mainscreen.dart';

// import 'package:auto_risk/view/users/screens/profiel_page.dart/profile_edit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MechanicDetailsPage extends StatelessWidget {
  MechanicDetailsPage({
    super.key,
    required this.name,
    required this.email,
    required this.number,
    required this.location,
  });
  final String name;
  final String email;
  final String number;
  final String location;

  final nameCtr = TextEditingController();
  final phoneCtr = TextEditingController();
  final emailCtr = TextEditingController();
  final locationCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameCtr.text = name;
    emailCtr.text = email;
    phoneCtr.text = number;
    locationCtr.text = location;
    // if (location.isEmpty) {
    //   locationCtr.text = '';
    // } else {
    //   locationCtr.text = location;
    // }
    locationCtr.text = location;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MechanicMainscreen()),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_back_ios),
                  sw(6),
                  customText(text: 'Back', fs: 14),
                ],
              ),
            ),
            sh(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(
                    'assets/images/profile_image.jpeg',
                  ),
                ),
                sw(24),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(text: name, fs: 22, fw: FontWeight.bold),
                    customText(text: email, fs: 14),
                  ],
                ),
              ],
            ),
            sh(16),
            customText(text: 'Name', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: nameCtr,
              readOnly: true,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'Mobile Number', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: phoneCtr,
              readOnly: true,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'E-Mail', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: emailCtr,
              readOnly: true,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[400]!),
                ),
              ),
            ),
            sh(16),
            customText(text: 'Location', fs: 16, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: locationCtr,
              readOnly: true,
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                filled: true,
                fillColor: location.isEmpty ? Colors.grey[300] : Colors.white,
                hintText: 'Enter location',
                hintStyle: TextStyle(color: Colors.black),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: MaterialButton(
                height: 50,
                minWidth: double.infinity,
                // padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                color: Color.fromRGBO(207, 35, 25, 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierColor: Colors.black.withOpacity(0.2),
                    builder: (context) {
                      return BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: Colors.grey.shade400),
                          ),
                          title: customText(
                            text: 'Do you want to delete your account',
                          ),
                          actionsAlignment: MainAxisAlignment.spaceEvenly,
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: customText(text: 'Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                await FirebaseFirestore.instance
                                    .collection("mechanics")
                                    .doc(FirebaseAuth.instance.currentUser!.uid)
                                    .delete();
                                showDialog(
                                  context: context,
                                  barrierColor: Colors.black.withOpacity(0.2),
                                  builder: (context) {
                                    return BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 5,
                                        sigmaY: 5,
                                      ),
                                      child: AlertDialog(
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset(
                                              'assets/icons/Vector-icon.png',
                                              width: 50,
                                            ),
                                            sh(10),
                                            customText(
                                              text: 'Account Deleted',
                                              fs: 18,
                                              fw: FontWeight.bold,
                                              color: Color.fromRGBO(
                                                207,
                                                35,
                                                25,
                                                1,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                  (route) => false,
                                );
                              },
                              child: customText(
                                text: 'Delete',
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: customText(
                  text: 'Delete Account',
                  fs: 16,
                  fw: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            sw(10),
            Expanded(
              child: MaterialButton(
                height: 50,
                minWidth: double.infinity,
                // padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                color: AppColors.primaryBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditMechanicDetails(
                        name: name,
                        email: email,
                        number: number,
                        location: location,
                      ),
                    ),
                  );
                },
                child: customText(
                  text: 'Edit',
                  fs: 16,
                  fw: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
