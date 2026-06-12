import 'dart:developer';

import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/model/request_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CreateRequestPage extends StatefulWidget {
  const CreateRequestPage({super.key});

  @override
  State<CreateRequestPage> createState() => _CreateRequestPageState();
}

bool isEditSelected = false;

final numberCtr = TextEditingController();
final locationCtr = TextEditingController();
final detailsCtr = TextEditingController();

List<String> issues = [
  "Engine Repair",
  "Brake System Repair",
  "Transmission Services",
  "Electrical System Repair",
  "Suspension & Steering",
  "Air Conditioning & Heating",
  "Tyre & Wheel Services",
  "Battery & Charging System",
  "Hybrid & EV Maintenance",
];

List<String> selectedIssue = [];

final uid = FirebaseAuth.instance.currentUser!.uid;

Map<String, dynamic>? userDetails;

class _CreateRequestPageState extends State<CreateRequestPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("users")
                .doc(uid)
                .snapshots(),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              userDetails = asyncSnapshot.data!.data();
              if (userDetails == null || userDetails!.isEmpty) {
                return Center(child: customText(text: 'No user found'));
              }

              final name = userDetails!["name"];
              final email = userDetails!["email"];
              final location = userDetails!["location"];
              final number = userDetails!["number"];

              locationCtr.text = location;
              numberCtr.text = number;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back_ios),
                        sw(6),
                        customText(text: 'Back', fs: 14),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(
                          'assets/images/profile_image.jpeg',
                        ),
                      ),
                      sw(14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(text: name, fs: 16, fw: FontWeight.bold),
                          sh(6),
                          customText(text: email, fs: 14),
                        ],
                      ),
                    ],
                  ),
                  sh(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      customText(
                        text: 'Mobile Number',
                        fs: 16,
                        fw: FontWeight.bold,
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            isEditSelected = !isEditSelected;
                          });
                        },
                        child: Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.primaryBlue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  sh(6),
                  TextField(
                    controller: numberCtr,
                    readOnly: isEditSelected,
                    decoration: InputDecoration(
                      hintText: 'Enter your number',
                      filled: true,
                      fillColor: Colors.white,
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
                  sh(10),
                  customText(
                    text: 'Your location',
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(6),
                  TextField(
                    controller: locationCtr,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hint: customText(
                        text:
                            'Enter the location where your vehicle is stuck or broken down.',
                        fs: 14,
                        color: AppColors.textFieldtextGrey,
                      ),
                      filled: true,
                      fillColor: AppColors.textFieldColor,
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
                  sh(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      customText(
                        text: 'Issue Type',
                        fs: 16,
                        fw: FontWeight.bold,
                      ),
                      Text(
                        '(Max 6)',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryRed,
                        ),
                      ),
                    ],
                  ),
                  sh(6),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setDialogState) {
                              return Dialog(
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sh(18),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            customText(
                                              text: 'Select Issue',
                                              fs: 18,
                                              fw: FontWeight.bold,
                                            ),
                                            Text(
                                              '(Max 6)',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: AppColors.primaryRed,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      sh(8),
                                      Divider(
                                        thickness: 2,
                                        color: Colors.black,
                                      ),
                                      ...List.generate(issues.length, (index) {
                                        bool isSelected = selectedIssue
                                            .contains(issues[index]);
                                        return Column(
                                          children: [
                                            ListTile(
                                              onTap: () {
                                                setDialogState(() {
                                                  if (isSelected) {
                                                    selectedIssue.remove(
                                                      issues[index],
                                                    );
                                                  } else {
                                                    if (selectedIssue.length <
                                                        6) {
                                                      selectedIssue.add(
                                                        issues[index],
                                                      );
                                                    }
                                                  }
                                                });
                                                log(selectedIssue.toString());
                                              },
                                              title: customText(
                                                text: issues[index],
                                                fs: 14,
                                              ),
                                              trailing: Icon(
                                                isSelected
                                                    ? Icons.radio_button_checked
                                                    : Icons.radio_button_off,
                                              ),
                                            ),
                                            index < issues.length - 1
                                                ? Divider(
                                                    thickness: 1,
                                                    color: Colors.black,
                                                  )
                                                : SizedBox(),
                                          ],
                                        );
                                      }),
                                      InkWell(
                                        onTap: () {
                                          setDialogState(() {
                                            issues.length;
                                          });
                                        },
                                        child: Container(
                                          height: 60,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryBlue,
                                            borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(10),
                                              bottomRight: Radius.circular(10),
                                            ),
                                          ),
                                          child: Center(
                                            child: customText(
                                              text: 'Save',
                                              fs: 16,
                                              fw: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.textFieldColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey[400]!),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customText(
                            text: 'Select the problem your vehicle is facing',
                            fs: 14,
                            color: AppColors.textFieldtextGrey,
                          ),
                          Icon(Icons.keyboard_arrow_down_outlined),
                        ],
                      ),
                    ),
                  ),
                  sh(10),
                  customText(
                    text: ' Additional Details (Optional)',
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(6),
                  TextField(
                    controller: detailsCtr,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hint: customText(
                        text: 'Describe the issue in detail',
                        fs: 14,
                        color: AppColors.textFieldtextGrey,
                      ),
                      filled: true,
                      fillColor: AppColors.textFieldColor,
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
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: InkWell(
        onTap: () async {
          RequestModel model = RequestModel(
            name: userDetails!["name"],
            email: userDetails!["email"],
            number: numberCtr.text,
            location: userDetails!["location"],
            details: detailsCtr.text,
            issue: selectedIssue,
            uid: uid,
          );
          await CloudServices().addRequestDetails(model, uid);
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
              text: 'Book Now',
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
