import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/admin/screens/admin_profile_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  bool isUser = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset('assets/images/AutoResQ.png', width: 120),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminProfilePage(),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 26,
                    backgroundImage: NetworkImage(
                      'https://images.rawpixel.com/image_png_800/cHJpdmF0ZS9sci9pbWFnZXMvd2Vic2l0ZS8yMDI0LTA5L3Jhd3BpeGVsX29mZmljZV8zMF9waG90b19vZl9tYW5faW5kaWFuX2FybXNfY3Jvc3NlZF9zZWxmLWNvbmZpZF8wMDgwMDBlNS00YjdiLTQ1N2UtYjA3Mi02NGMwOGIwMWQ2ZmEucG5n.png',
                    ),
                  ),
                ),
              ],
            ),
            sh(10),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isUser = true;
                      });
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: isUser ? AppColors.primaryBlue : Colors.white,
                        border: isUser
                            ? null
                            : Border(
                                bottom: BorderSide(),
                                left: BorderSide(),
                                top: BorderSide(),
                              ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          topLeft: Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Users',
                          style: TextStyle(
                            fontSize: 16,
                            color: isUser ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isUser = false;
                      });
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: isUser ? Colors.white : AppColors.primaryBlue,
                        border: isUser
                            ? Border(
                                bottom: BorderSide(),
                                right: BorderSide(),
                                top: BorderSide(),
                              )
                            : null,
                        borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Mechanics',
                          style: TextStyle(
                            color: isUser ? Colors.black : Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            sh(10),
            isUser
                ? SizedBox(
                    child: FutureBuilder(
                      future: FirebaseFirestore.instance
                          .collection('users')
                          .get(),
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }

                        final userDetails = asyncSnapshot.data!.docs;

                        if (userDetails.isEmpty) {
                          return Center(
                            child: customText(text: 'No User Details'),
                          );
                        }
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: userDetails.length,
                          itemBuilder: (context, index) {
                            final name = userDetails[index]["name"];
                            final location = userDetails[index]["location"];
                            final number = userDetails[index]["number"];
                            final email = userDetails[index]["email"];
                            return Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          "https://thumbs.dreamstime.com/b/default-user-profile-icon-social-media-picture-flat-symbol-round-grey-shape-person-set-gender-neutral-sign-simple-circular-387560956.jpg",
                                          height: 100,
                                          width: 100,
                                        ),
                                      ),
                                      sw(16),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          customText(
                                            text: name,
                                            fs: 18,
                                            fw: FontWeight.bold,
                                          ),
                                          customText(text: location, fs: 14),
                                          customText(text: number),
                                          customText(text: email),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                sh(10),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  )
                : SizedBox(
                    child: FutureBuilder(
                      future: FirebaseFirestore.instance
                          .collection("mechanics")
                          .get(),
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }

                        final mechanicDetails = asyncSnapshot.data!.docs;
                        if (mechanicDetails.isEmpty) {
                          return Center(
                            child: customText(text: 'No Mechanic Details'),
                          );
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: mechanicDetails.length,
                          itemBuilder: (context, index) {
                            final name = mechanicDetails[index]["name"];
                            final location =
                                mechanicDetails[index]["workShopAddress"];
                            final number = mechanicDetails[index]["number"];
                            final service =
                                mechanicDetails[index]["specailizations"]
                                    as List<dynamic>;
                            // final
                            return Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey,
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          "https://cdn-icons-png.flaticon.com/512/81/81159.png",
                                          height: 100,
                                          width: 100,
                                        ),
                                      ),
                                      sw(16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            customText(
                                              text: name,
                                              fs: 18,
                                              fw: FontWeight.bold,
                                            ),
                                            customText(text: location, fs: 14),
                                            customText(text: number),
                                            SizedBox(
                                              width: double.infinity,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  customText(
                                                    text:
                                                        '${service.length} Services',
                                                    fs: 14,
                                                    color:
                                                        AppColors.primaryBlue,
                                                  ),
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal: 14,
                                                          vertical: 4,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: Color.fromRGBO(
                                                        18,
                                                        139,
                                                        40,
                                                        1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            50,
                                                          ),
                                                    ),
                                                    child: customText(
                                                      text: 'Available',
                                                      fs: 14,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sh(10),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
