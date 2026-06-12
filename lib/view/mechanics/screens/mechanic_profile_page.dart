import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/customContainer.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/auth/login_screen.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_datails_page.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_professional_details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class MechanicProfilePage extends StatelessWidget {
  const MechanicProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_back_ios, size: 20),
                  sw(6),
                  customText(text: 'Back', fs: 14),
                ],
              ),
            ),
            FutureBuilder(
              future: FirebaseFirestore.instance
                  .collection("mechanics")
                  .doc(uid)
                  .get(),
              builder: (context, asyncSnapshot) {
                if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 40,
                    ),
                    child: Column(
                      children: [
                        Shimmer(
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.grey.shade300,
                          ),
                        ),

                        const SizedBox(height: 20),
                        Shimmer(
                          child: Container(
                            width: 150,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Shimmer(
                          child: Container(
                            width: 220,
                            height: 14,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        ...List.generate(
                          5,
                          (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Shimmer(
                              child: Container(
                                height: 60,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                if (!asyncSnapshot.hasData || asyncSnapshot.data == null) {
                  return Center(child: Text('No data found'));
                }

                final userDetails =
                    asyncSnapshot.data!.data() as Map<String, dynamic>;
                if (userDetails.isEmpty) {
                  return Center(child: Text('No user details found'));
                }
                final name = userDetails["name"] ?? '';
                final email = userDetails["email"] ?? '';
                final phone = userDetails["number"] ?? '';
                final location = userDetails["location"] ?? '';

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/AutoResQ.png', width: 120),
                      sh(24),
                      Center(
                        child: Flex(
                          direction: Axis.vertical,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: AssetImage(
                                'assets/images/profile_image.jpeg',
                              ),
                            ),
                            sh(20),
                            customText(text: name, fs: 22, fw: FontWeight.bold),
                            customText(text: email, fs: 14),
                            sh(40),
                            customContainer(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return MechanicDetailsPage(
                                        name: name,
                                        email: email,
                                        number: phone,
                                        location: location,
                                      );
                                    },
                                  ),
                                );
                              },
                              image: 'assets/icons/profile_icon.png',
                              text: 'Mechanic Details',
                            ),
                            sh(6),
                            customContainer(
                              image: 'assets/icons/pro_details_icon.png',
                              text: 'Professional Details',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        MechanicProfessionalDetails(),
                                  ),
                                );
                              },
                            ),
                            sh(6),
                            customContainer(
                              image: 'assets/icons/notifiction_icon.png',
                              text: 'Notification',
                            ),
                            sh(6),
                            customContainer(
                              image: 'assets/icons/terms_icon.png',
                              text: 'Terms and Policy',
                              isIcon: false,
                            ),
                            sh(26),
                            InkWell(
                              onTap: () async {
                                await FirebaseAuth.instance.signOut();
                                if (context.mounted) {
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LoginScreen(),
                                    ),
                                    (route) => false,
                                  );
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: BoxBorder.all(
                                    color: Colors.grey[400]!,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/icons/logout_icon.png',
                                      width: 34,
                                    ),
                                    sw(20),
                                    customText(
                                      text: 'Log Out',
                                      fs: 16,
                                      color: Color.fromRGBO(207, 35, 25, 1),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
