import 'dart:developer';

import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class MechanicHomescreen extends StatefulWidget {
  const MechanicHomescreen({super.key});

  @override
  State<MechanicHomescreen> createState() => _MechanicHomescreenState();
}

class _MechanicHomescreenState extends State<MechanicHomescreen> {
  int isSelected = 0;
  final paymentCtr = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/AutoResQ.png', width: 120),
              sh(10),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isSelected = 0;
                        });
                      },
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: isSelected == 0
                              ? AppColors.primaryBlue
                              : Colors.white,
                          border: isSelected == 0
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
                            'Requests',
                            style: TextStyle(
                              fontSize: 16,
                              color: isSelected == 0
                                  ? Colors.white
                                  : Colors.black,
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
                          isSelected = 1;
                          ;
                        });
                      },
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: isSelected == 0
                              ? Colors.white
                              : AppColors.primaryBlue,
                          border: isSelected == 0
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
                            'Accepted',
                            style: TextStyle(
                              color: isSelected == 0
                                  ? Colors.black
                                  : Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              sh(14),
              StreamBuilder(
                stream: isSelected == 0
                    ? FirebaseFirestore.instance
                          .collection("requestDetails")
                          .where("ismMechanicAccept", isEqualTo: 0)
                          .snapshots()
                    : FirebaseFirestore.instance
                          .collection("requestDetails")
                          .where("ismMechanicAccept", isEqualTo: 1)
                          .where(
                            "mechUid",
                            isEqualTo: FirebaseAuth.instance.currentUser!.uid,
                          )
                          .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final data = asyncSnapshot.data!.docs;

                  if (data.isEmpty) {
                    return ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(context).size.height * 0.7,
                      ),
                      child: Center(child: Text('No data found')),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      Timestamp? timestamp = data[index]["date"];
                      if (timestamp == null) {
                        return const SizedBox();
                      }
                      DateTime date = timestamp.toDate();
                      String formattedDate = DateFormat(
                        'MMMM d, yyyy',
                      ).format(date);
                      String formattedTime = DateFormat("h:mm a").format(date);
                      final name = data[index]["name"];
                      final location = data[index]["location"];
                      final number = data[index]["number"];
                      final requestedServices = List<String>.from(
                        data[index]["issues"] ?? "",
                      );
                      final isMechanicAccept = data[index]["ismMechanicAccept"];
                      final details = data[index]["details"];
                      final mechName = data[index]["mechName"] ?? "No mechanic";
                      final status = data[index]["status"];
                      final isPaid = data[index]["paid"];
                      // final uid = data[index]["uid"];
                      return InkWell(
                        onTap: () {
                          isMechanicAccept == 0
                              ? showDialopForAccept(
                                  context: context,
                                  selectedServices: requestedServices,
                                  issueDescription: details,
                                  date: formattedDate,
                                  status: isMechanicAccept,
                                  location: location,
                                  uid: data[index].id,
                                  mechUid:
                                      FirebaseAuth.instance.currentUser!.uid,
                                )
                              : showDialopAfterAccepted(
                                  context: context,
                                  selectedServices: requestedServices,
                                  issueDescription: details,
                                  date: formattedDate,
                                  isMechanicAccept: isMechanicAccept,
                                  status: status,
                                  location: location,
                                  mechName: mechName,
                                  paymentCtr: paymentCtr,
                                  isPaid: isPaid,
                                  reqUid: data[index].id,
                                );
                        },
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(color: Colors.grey, blurRadius: 1),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          customText(
                                            text: name,
                                            fs: 18,
                                            fw: FontWeight.bold,
                                          ),
                                          sh(4),
                                          customText(text: location, fs: 14),
                                          sh(4),
                                          customText(text: number, fs: 14),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          customText(
                                            text: formattedDate,
                                            fs: 14,
                                          ),
                                          sh(4),
                                          customText(
                                            text: formattedTime,
                                            fs: 14,
                                          ),
                                          sh(8),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isMechanicAccept == 0
                                                  ? AppColors.primaryRed
                                                  : Colors.green,
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                            ),
                                            child: customText(
                                              text: isMechanicAccept == 0
                                                  ? 'Pending'
                                                  : 'Accepted',
                                              fs: 14,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  sh(10),
                                  customText(
                                    text: 'Service Requested',
                                    fs: 14,
                                    color: AppColors.primaryBlue,
                                  ),
                                  sh(8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: List.generate(
                                      requestedServices.length,
                                      (index) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(requestedServices[index]),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            sh(10),
                          ],
                        ),
                      );
                    },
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

/////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////

Future<dynamic> showDialopForAccept({
  required BuildContext context,
  required List<String> selectedServices,
  required String issueDescription,
  required String date,
  required int status,
  required String location,
  required String uid,
  required String mechUid,
}) async {
  return showDialog(
    context: context,
    builder: (context) {
      bool isLoading = false;
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customText(
                  text: 'Breakdown Location',
                  fs: 14,
                  color: AppColors.textFieldtextGrey,
                ),
                customText(text: location, fs: 16),
                sh(14),
                customText(
                  text: 'Service Requested',
                  fs: 14,
                  color: AppColors.textFieldtextGrey,
                ),
                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Column(
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: customText(
                                      text: 'Selected Services',
                                      fs: 16,
                                      fw: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Divider(thickness: 2),
                                ...List.generate(selectedServices.length, (
                                  index,
                                ) {
                                  return Column(
                                    children: [
                                      sh(4),
                                      customText(
                                        text: selectedServices[index],
                                        fs: 14,
                                      ),
                                      sh(4),
                                      index < selectedServices.length - 1
                                          ? Divider()
                                          : SizedBox(),
                                    ],
                                  );
                                }),
                                sh(10),
                                MaterialButton(
                                  height: 60,
                                  minWidth: double.infinity,
                                  color: AppColors.primaryBlue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.only(
                                      bottomLeft: Radius.circular(10),
                                      bottomRight: Radius.circular(10),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: customText(
                                    text: 'Back',
                                    fs: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        customText(
                          text: '${selectedServices.length} Service selected',
                          fs: 16,
                          fw: FontWeight.bold,
                        ),
                        Image.asset(
                          'assets/icons/down_arrow_icon.png',
                          width: 10,
                        ),
                      ],
                    ),
                  ),
                ),
                sh(14),
                customText(
                  text: 'Issue Description',
                  color: AppColors.textFieldtextGrey,
                  fs: 14,
                ),
                customText(text: issueDescription, fs: 16, fw: FontWeight.bold),
                sh(14),
                customText(
                  text: 'Requested On',
                  color: AppColors.textFieldtextGrey,
                  fs: 14,
                ),
                customText(text: date, fs: 16, fw: FontWeight.bold),
                sh(14),
                customText(text: 'Status', fs: 14),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 1)],
                  ),
                  child: customText(
                    text: 'No Mechanic Picked',
                    color: AppColors.primaryRed,
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                ),
                sh(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.primaryRed,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: customText(
                              text: 'Cancel',
                              fs: 14,
                              color: AppColors.primaryRed,
                            ),
                          ),
                        ),
                      ),
                    ),
                    sw(6),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          setDialogState(() {
                            isLoading = true;
                          });
                          await CloudServices().acceptRequestDetails(
                            uid,
                            mechUid,
                          );
                          Navigator.pop(context);
                          setDialogState(() {
                            isLoading = false;
                          });
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: isLoading
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  )
                                : customText(
                                    text: 'Accept',
                                    fs: 14,
                                    color: Colors.white,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

//////////////////////////////////////////////////////////////////////////////////
///

Future<dynamic> showDialopAfterAccepted({
  required BuildContext context,
  required List<String> selectedServices,
  required String issueDescription,
  required String date,
  required int isMechanicAccept,
  required String location,
  required TextEditingController paymentCtr,
  int isPaid = 0,
  required String mechName,
  required int status,
  required String reqUid,
}) async {
  return showDialog(
    context: context,
    builder: (context) {
      String selectedValue = '0';
      int selectedStatus = 0;
      int selected = 0;
      bool isLoading = false;
      return StatefulBuilder(
        builder: (context, dialogState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  customText(
                    text: 'Breakdown Location',
                    fs: 14,
                    color: AppColors.textFieldtextGrey,
                  ),
                  customText(text: location, fs: 16),
                  sh(14),
                  customText(
                    text: 'Service Requested',
                    fs: 14,
                    color: AppColors.textFieldtextGrey,
                  ),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Column(
                                // crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: customText(
                                        text: 'Selected Services',
                                        fs: 16,
                                        fw: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Divider(thickness: 2),
                                  ...List.generate(selectedServices.length, (
                                    index,
                                  ) {
                                    return Column(
                                      children: [
                                        sh(4),
                                        customText(
                                          text: selectedServices[index],
                                          fs: 14,
                                        ),
                                        sh(4),
                                        index < selectedServices.length - 1
                                            ? Divider()
                                            : SizedBox(),
                                      ],
                                    );
                                  }),
                                  sh(10),
                                  MaterialButton(
                                    height: 60,
                                    minWidth: double.infinity,
                                    color: AppColors.primaryBlue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.only(
                                        bottomLeft: Radius.circular(10),
                                        bottomRight: Radius.circular(10),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: customText(
                                      text: 'Back',
                                      fs: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(color: Colors.grey, blurRadius: 1),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customText(
                            text: '${selectedServices.length} Service selected',
                            fs: 16,
                            fw: FontWeight.bold,
                          ),
                          Image.asset(
                            'assets/icons/down_arrow_icon.png',
                            width: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  sh(14),
                  customText(
                    text: 'Issue Description',
                    color: AppColors.textFieldtextGrey,
                    fs: 14,
                  ),
                  customText(
                    text: issueDescription,
                    fs: 16,
                    fw: FontWeight.bold,
                  ),
                  sh(14),
                  customText(
                    text: 'Assigned Mechanic',
                    color: AppColors.textFieldtextGrey,
                    fs: 14,
                  ),
                  customText(text: mechName, fs: 16, fw: FontWeight.bold),
                  sh(14),
                  customText(
                    text: 'Requested On',
                    color: AppColors.textFieldtextGrey,
                    fs: 14,
                  ),
                  customText(text: date, fs: 16, fw: FontWeight.bold),
                  sh(14),
                  customText(text: 'Status', fs: 14),
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          // String selectedValue = '0';
                          return StatefulBuilder(
                            builder: (context, setDialogState) {
                              return Dialog(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          top: 16,
                                          left: 10,
                                          bottom: 8,
                                        ),
                                        child: customText(
                                          text: 'Select Status',
                                          fs: 16,
                                          fw: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Divider(color: Colors.black, thickness: 2),
                                    RadioListTile<String>(
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      title: customText(
                                        text: 'Mechanic Picked',
                                        fs: 14,
                                        color: Color.fromRGBO(175, 82, 222, 1),
                                      ),
                                      value: "1",
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setDialogState(() {
                                          selectedValue = value!;
                                          selected = 1;
                                          log(selectedValue);
                                        });
                                      },
                                    ),
                                    Divider(color: Colors.black),
                                    RadioListTile<String>(
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      title: customText(
                                        text: 'On the Way',
                                        fs: 14,
                                        color: AppColors.primaryBlue,
                                      ),
                                      value: "2",
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setDialogState(() {
                                          selectedValue = value!;
                                          // selectedStatus = 2;
                                          selected = 2;
                                          log(selectedValue);
                                        });
                                      },
                                    ),
                                    Divider(color: Colors.black),
                                    RadioListTile<String>(
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      title: customText(
                                        text: 'Work in Progress',
                                        fs: 14,
                                        color: Color.fromRGBO(255, 204, 0, 1),
                                      ),
                                      value: "3",
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setDialogState(() {
                                          selectedValue = value!;
                                          // selectedStatus = 3;
                                          selected = 3;
                                          log(selectedValue);
                                        });
                                      },
                                    ),
                                    Divider(color: Colors.black),
                                    RadioListTile<String>(
                                      controlAffinity:
                                          ListTileControlAffinity.trailing,
                                      title: customText(
                                        text: 'Completed',
                                        fs: 14,
                                        color: Color.fromRGBO(18, 139, 40, 1),
                                      ),
                                      value: "4",
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setDialogState(() {
                                          selectedValue = value!;
                                          // selectedStatus = 4;
                                          selected = 4;
                                          log(selectedValue);
                                        });
                                      },
                                    ),
                                    MaterialButton(
                                      height: 66,
                                      minWidth: double.infinity,
                                      color: AppColors.primaryBlue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadiusGeometry.only(
                                          bottomLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                        ),
                                      ),
                                      onPressed: () {
                                        dialogState(() {
                                          setDialogState(() {});
                                          Navigator.pop(context);
                                          selectedStatus = selected;
                                        });
                                      },
                                      child: customText(
                                        text: 'Select',
                                        color: Colors.white,
                                        fs: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(color: Colors.grey, blurRadius: 1),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          currentRequestStatus(selectedStatus),
                          Image.asset(
                            'assets/icons/down_arrow_icon.png',
                            width: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  sh(14),
                  customText(
                    text: 'Final Repair Cost',
                    color: AppColors.textFieldtextGrey,
                    fs: 14,
                  ),
                  TextField(
                    controller: paymentCtr,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.textFieldColor,
                      hintText: '₹ Enter the total repair amount',
                      hintStyle: TextStyle(fontSize: 14),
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
                  sh(14),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          dialogState(() {
                            isPaid = 0;
                          });
                        },
                        child: Container(
                          width: 100,
                          padding: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: isPaid == 1
                                ? AppColors.textFieldColor
                                : AppColors.primaryRed,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: customText(
                              text: 'Unpaid',
                              fs: 14,
                              color: isPaid == 1
                                  ? AppColors.textFieldtextGrey
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ),
                      sw(14),
                      InkWell(
                        onTap: () {
                          dialogState(() {
                            isPaid = 1;
                          });
                        },
                        child: Container(
                          width: 100,
                          padding: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: isPaid == 1
                                ? Color.fromRGBO(18, 139, 40, 1)
                                : AppColors.textFieldColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: customText(
                              text: 'Paid',
                              fs: 14,
                              color: isPaid == 1 ? Colors.white : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  sh(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.primaryRed,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: customText(
                                text: 'Cancel',
                                fs: 14,
                                color: AppColors.primaryRed,
                              ),
                            ),
                          ),
                        ),
                      ),
                      sw(6),
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            dialogState(() {
                              isLoading = true;
                            });
                            final reqDoc = await FirebaseFirestore.instance
                                .collection("requestDetails")
                                .doc(reqUid)
                                .get();
                            reqDoc.reference.update({
                              "status": selectedStatus,
                              "finalCost": paymentCtr.text.trim(),
                              "paid": isPaid,
                            });
                            Navigator.pop(context);
                            dialogState(() {
                              isLoading = false;
                            });
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              // color: AppColors.primaryBlue,
                              color: AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: isLoading
                                  ? SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    )
                                  : customText(
                                      text: 'Accept',
                                      fs: 14,
                                      color: Colors.white,
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

//////////////////////////////////////////////////////////////////////////////////
///

Widget currentRequestStatus(int status) {
  switch (status) {
    case 0:
      return customText(
        text: 'No Mechanic Picked',
        fs: 16,
        color: Color.fromRGBO(175, 82, 222, 1),
      );
    case 1:
      return customText(
        text: 'Mechanic Picked',
        fs: 16,
        color: Color.fromRGBO(175, 82, 222, 1),
      );

    case 2:
      return customText(
        text: 'On the Way',
        fs: 14,
        color: AppColors.primaryBlue,
      );
    case 3:
      return customText(
        text: 'Work in Progress',
        fs: 14,
        color: Color.fromRGBO(255, 204, 0, 1),
      );
    case 4:
      return customText(
        text: 'Completed',
        fs: 14,
        color: Color.fromRGBO(18, 139, 40, 1),
      );
    default:
      return SizedBox();
  }
}

String reqStatusText(int status) {
  switch (status) {
    case 0:
      return 'No Mechanic Picked';
    case 1:
      return 'Mechanic Picked';
    case 2:
      return 'On the Way';
    case 3:
      return 'Work in Progress';
    case 4:
      return 'Completed';
    default:
      return '';
  }
}

Color reqStatusColor(int status) {
  switch (status) {
    case 0:
      return AppColors.primaryRed;
    case 1:
      return Colors.purpleAccent;
    case 2:
      return AppColors.primaryBlue;
    case 3:
      return Colors.orange;
    case 4:
      return Colors.green;
    default:
      return Colors.transparent;
  }
}
