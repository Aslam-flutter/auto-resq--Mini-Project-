import 'dart:developer';

import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/model/mechanic_details_model.dart';
import 'package:auto_risk/view/auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MechanicProfessionalDetails extends StatefulWidget {
  const MechanicProfessionalDetails({super.key});

  @override
  State<MechanicProfessionalDetails> createState() =>
      _MechanicProfessionalDetailsState();
}

class _MechanicProfessionalDetailsState
    extends State<MechanicProfessionalDetails> {
  final nameCtr = TextEditingController();
  final addressCtr = TextEditingController();
  final idproofCtr = TextEditingController();

  int isExperienceSelected = -1;
  String experience = "";

  final List<String> specializations = [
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

  List<String> selectedSpeciazations = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              customText(
                text: 'Professional Details',
                fs: 24,
                fw: FontWeight.bold,
              ),
              customText(
                text: 'Enter your works and workshop details for verification.',
                fs: 14,
                color: Color.fromRGBO(74, 74, 74, 1),
              ),
              sh(10),
              Stack(
                children: [
                  CircleAvatar(
                    radius: 47,
                    backgroundColor: Color.fromRGBO(217, 217, 217, 1),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Icon(Icons.person, size: 54),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 5,
                    child: Container(
                      padding: EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              sh(10),
              Flex(
                direction: Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  customText(
                    text: 'Workshop Name',
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(6),
                  TextFormField(
                    controller: nameCtr,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.textFieldColor,
                      hintText: 'Enter your Workshop Name',
                      hintStyle: TextStyle(
                        color: AppColors.textFieldtextGrey,
                        fontSize: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  sh(10),
                  customText(
                    text: 'Workshop Address',
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(6),
                  TextFormField(
                    controller: addressCtr,
                    maxLines: 2,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.textFieldColor,
                      hintText: 'Enter your Workshop Address',
                      hintStyle: TextStyle(
                        color: AppColors.textFieldtextGrey,
                        fontSize: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  sh(10),
                  customText(text: 'Experience', fs: 16, fw: FontWeight.bold),
                  sh(6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            isExperienceSelected = 1;
                            experience = '0-2 years';
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: isExperienceSelected != 1
                                ? AppColors.textFieldColor
                                : AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: customText(
                            text: '0-2 Year',
                            fs: 14,
                            color: isExperienceSelected != 1
                                ? AppColors.textFieldtextGrey
                                : Colors.white,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            isExperienceSelected = 2;
                            experience = '2-5 years';
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: isExperienceSelected != 2
                                ? AppColors.textFieldColor
                                : AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: customText(
                            text: '2-5 Year',
                            fs: 14,
                            color: isExperienceSelected != 2
                                ? AppColors.textFieldtextGrey
                                : Colors.white,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            isExperienceSelected = 3;
                            experience = '5+ years';
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: isExperienceSelected != 3
                                ? AppColors.textFieldColor
                                : AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: customText(
                            text: '5+ Year',
                            fs: 14,
                            color: isExperienceSelected != 3
                                ? AppColors.textFieldtextGrey
                                : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  sh(10),
                  customText(text: 'Id Proof', fs: 16, fw: FontWeight.bold),
                  sh(6),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: idproofCtr,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColors.textFieldColor,
                            hint: customText(
                              text: 'Add Id Proof',
                              fs: 14,
                              color: AppColors.textFieldtextGrey,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      sw(6),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(64, 135, 241, 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: customText(
                          text: 'Add',
                          fs: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  sh(10),
                  customText(
                    text: 'Specializations',
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(6),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setStateDialog) {
                              return AlertDialog(
                                backgroundColor: Colors.white,
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Select issue',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    customText(
                                      text: '(Max 6)',
                                      fs: 12,
                                      color: Color.fromRGBO(207, 35, 25, 1),
                                    ),
                                  ],
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      height: 500,
                                      width: double.maxFinite,
                                      child: ListView.builder(
                                        // shrinkWrap: true,
                                        // physics: NeverScrollableScrollPhysics(),
                                        itemCount: specializations.length,
                                        itemBuilder: (context, index) {
                                          bool isSelected =
                                              selectedSpeciazations.contains(
                                                specializations[index],
                                              );
                                          return ListTile(
                                            onTap: () {
                                              setStateDialog(() {
                                                if (isSelected) {
                                                  selectedSpeciazations.remove(
                                                    specializations[index],
                                                  );
                                                } else {
                                                  if (selectedSpeciazations
                                                          .length <
                                                      6) {
                                                    selectedSpeciazations.add(
                                                      specializations[index],
                                                    );
                                                  }
                                                }
                                              });

                                              log(
                                                selectedSpeciazations
                                                    .toString(),
                                              );
                                            },
                                            title: Text(
                                              specializations[index],
                                              style: TextStyle(fontSize: 14),
                                            ),
                                            trailing: Icon(
                                              isSelected
                                                  ? Icons.radio_button_checked
                                                  : Icons.radio_button_off,
                                              color: isSelected
                                                  ? AppColors.primaryBlue
                                                  : Colors.grey,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      selectedSpeciazations.clear();
                                      Navigator.pop(context);
                                    },
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        specializations.length;
                                      });
                                      Navigator.pop(context);
                                    },
                                    child: Text('Save'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.textFieldColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customText(
                            text: selectedSpeciazations.isEmpty
                                ? 'Select Specializations'
                                : '${selectedSpeciazations.length}  specializations selected',
                            fs: 14,
                            color: AppColors.textFieldtextGrey,
                          ),
                          Icon(Icons.arrow_downward),
                        ],
                      ),
                    ),
                  ),
                  sh(20),
                  MaterialButton(
                    height: 60,
                    minWidth: double.infinity,
                    color: AppColors.primaryBlue,
                    // textColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    onPressed: () async {
                      MechanicDetailsModel model = MechanicDetailsModel(
                        workShopName: nameCtr.text.trim(),
                        workShopAddress: addressCtr.text.trim(),
                        idProof: idproofCtr.text.trim(),
                        specializations: selectedSpeciazations,
                        experience: experience,
                        isdetailsCompleted: 1,
                      );

                      await CloudServices().updateMechanicDetails(
                        model,
                        FirebaseAuth.instance.currentUser!.uid,
                      );

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (route) => false,
                      );

                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  'assets/icons/success_icon.png',
                                  height: 100,
                                ),
                                sh(16),
                                customText(
                                  text: 'Requested Successfully',
                                  fs: 18,
                                  color: Color.fromRGBO(18, 139, 40, 1),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: customText(
                      text: 'Request for Account Creation',
                      fs: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
