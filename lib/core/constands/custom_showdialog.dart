import 'dart:ui';

import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/view/mechanics/screens/mechanic_homescreen.dart';
import 'package:flutter/material.dart';

Future<dynamic> customDialog({
  required BuildContext context,
  String locaton = '',
  String issue = '',
  String issueDescription = '',
  String mechanic = '',
  String date = '',
  int status = 0,
  String status2 = '',
}) {
  return showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.2),
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AlertDialog(
          backgroundColor: Colors.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customText(
                text: 'Breakdown Location',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              customText(text: locaton, fs: 16, fw: FontWeight.bold),
              sh(10),
              customText(
                text: 'Issue',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              customText(
                text: issue,
                fs: 16,
                color: AppColors.primaryBlue,
                fw: FontWeight.bold,
              ),
              sh(10),
              customText(
                text: 'Issue Description',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              customText(text: issueDescription, fs: 16, fw: FontWeight.bold),
              sh(10),
              customText(
                text: 'Assigned Mechanic',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              customText(text: mechanic, fs: 16, fw: FontWeight.bold),
              sh(10),
              customText(
                text: 'Requested On',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              customText(text: date, fs: 16, fw: FontWeight.bold),
              sh(10),
              customText(
                text: 'Status',
                color: Color.fromRGBO(125, 125, 125, 1),
                fs: 14,
              ),
              currentRequestStatus(status),
              // customText(text: '($status2)', fs: 12),
              sh(20),
              MaterialButton(
                color: Color.fromRGBO(207, 35, 25, 1),
                textColor: Colors.white,
                height: 50,
                minWidth: double.infinity,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onPressed: () {},
                child: Text('Close'),
              ),
            ],
          ),
        ),
      );
    },
  );
}
