import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_homescreen.dart';
import 'package:auto_risk/view/user/screens/create_request_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  bool isSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/AutoResQ.png', width: 120),
                sh(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            isSelected = true;
                          });
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryBlue
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.transparent
                                  : Colors.black,
                            ),
                          ),
                          child: Center(
                            child: customText(
                              text: 'Requested',
                              fs: 14,
                              fw: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    sw(10),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            isSelected = false;
                          });
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.transparent,
                            ),
                          ),
                          child: Center(
                            child: customText(
                              text: 'Others',
                              fs: 14,
                              fw: FontWeight.bold,
                              color: isSelected ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                sh(10),
                StreamBuilder(
                  stream: isSelected
                      ? FirebaseFirestore.instance
                            .collection("requestDetails")
                            .where("status", isEqualTo: 0)
                            .snapshots()
                      : FirebaseFirestore.instance
                            .collection("requestDetails")
                            .where("status", isNotEqualTo: 0)
                            .snapshots(),
                  builder: (context, asyncSnapshot) {
                    if (asyncSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final reqDetails = asyncSnapshot.data!.docs;
                    if (reqDetails.isEmpty) {
                      return Center(
                        child: customText(
                          text: 'No Requests Created',
                          fs: 24,
                          fw: FontWeight.w500,
                          color: Color.fromRGBO(125, 125, 125, 1),
                        ),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: reqDetails.length,
                      itemBuilder: (context, index) {
                        Timestamp timestamp = reqDetails[index]["date"];
                        DateTime dateTime = timestamp.toDate();
                        final String formattedDate = DateFormat(
                          "MMMM dd, yyyy",
                        ).format(dateTime);
                        final details = reqDetails[index]["details"];
                        final location = reqDetails[index]["location"];
                        final issues =
                            reqDetails[index]["issues"] as List<dynamic>;
                        final status = reqDetails[index]["status"];
                        final mechName = reqDetails[index]["mechName"];
                        return Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(color: Colors.grey, blurRadius: 2),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customText(
                                    text: formattedDate,
                                    fs: 14,
                                    color: Color.fromRGBO(0, 0, 0, 1),
                                  ),
                                  sh(4),
                                  customText(
                                    text: location,
                                    fs: 16,
                                    fw: FontWeight.bold,
                                  ),
                                  sh(4),
                                  customText(
                                    text: '${issues.length} issues',
                                    fs: 14,
                                    fw: FontWeight.bold,
                                    color: AppColors.primaryBlue,
                                  ),
                                  sh(2),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: reqStatusColor(status),
                                          borderRadius: BorderRadius.circular(
                                            50,
                                          ),
                                        ),
                                        child: customText(
                                          text: reqStatusText(status),
                                          fs: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return AlertDialog(
                                                backgroundColor: Colors.white,
                                                content: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    customText(
                                                      text:
                                                          'Breakdown Location',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    customText(
                                                      text: location,
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                    ),
                                                    sh(6),
                                                    customText(
                                                      text: 'Issue',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    customText(
                                                      text:
                                                          '${issues.length} Issues selected',
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                      color:
                                                          AppColors.primaryBlue,
                                                    ),
                                                    sh(6),
                                                    customText(
                                                      text: 'Issue Description',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    customText(
                                                      text: details,
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                    ),
                                                    sh(6),
                                                    customText(
                                                      text: 'Assigned Mechanic',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    customText(
                                                      text: mechName,
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                    ),
                                                    sh(6),
                                                    customText(
                                                      text: ' Requested On',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    customText(
                                                      text: formattedDate,
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                    ),
                                                    sh(6),
                                                    customText(
                                                      text: 'Status',
                                                      fs: 14,
                                                      color: Color.fromRGBO(
                                                        125,
                                                        125,
                                                        125,
                                                        1,
                                                      ),
                                                    ),
                                                    currentRequestStatus(
                                                      status,
                                                    ),
                                                  ],
                                                ),
                                                actions: [
                                                  MaterialButton(
                                                    height: 50,
                                                    minWidth: double.infinity,
                                                    color: AppColors.primaryRed,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: customText(
                                                      text: 'Close',
                                                      fs: 16,
                                                      fw: FontWeight.bold,
                                                      color: Colors.white70,
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                        child: Text(
                                          'View Details',
                                          style: TextStyle(
                                            decoration:
                                                TextDecoration.underline,
                                            fontSize: 14,
                                            color: AppColors.primaryBlue,
                                          ),
                                        ),
                                      ),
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
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateRequestPage()),
          );
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 10),
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: customText(
              text: 'Create a request',
              fs: 14,
              fw: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
