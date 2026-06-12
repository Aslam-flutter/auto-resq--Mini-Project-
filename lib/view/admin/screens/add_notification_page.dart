import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/model/notification_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddNotificationPage extends StatelessWidget {
  AddNotificationPage({super.key});
  final headingCtr = TextEditingController();
  final contentCtr = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.arrow_back_ios, size: 20),
                  customText(text: 'Back', fs: 16),
                ],
              ),
            ),
            sh(16),
            customText(text: 'Add Notification', fs: 22, fw: FontWeight.bold),
            sh(10),
            customText(text: 'Heading', fs: 18, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: headingCtr,
              decoration: InputDecoration(
                filled: true,
                fillColor: headingCtr.text.isEmpty
                    ? AppColors.textFieldColor
                    : Colors.white,
                hintText: 'Enter Notification Heading',
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(63, 63, 63, 1),
                ),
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
            customText(text: 'Content', fs: 18, fw: FontWeight.bold),
            sh(6),
            TextField(
              controller: contentCtr,
              maxLines: 12,
              decoration: InputDecoration(
                filled: true,
                fillColor: contentCtr.text.isEmpty
                    ? AppColors.textFieldColor
                    : Colors.white,
                hintText: 'Enter Notification Content',
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(63, 63, 63, 1),
                ),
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
            sh(20),
            MaterialButton(
              color: AppColors.primaryBlue,
              height: 60,
              minWidth: double.infinity,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onPressed: () {
                showCupertinoDialog(
                  context: context,
                  builder: (context) {
                    return CupertinoAlertDialog(
                      content: customText(
                        text: 'Confirm To Publish Notification?',
                        fs: 18,
                        fw: FontWeight.bold,
                      ),
                      actions: [
                        MaterialButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: customText(
                            text: 'Cancel',
                            fs: 14,
                            color: AppColors.primaryRed,
                          ),
                        ),
                        MaterialButton(
                          onPressed: () async {
                            NotificationModel model = NotificationModel(
                              heading: headingCtr.text.trim(),
                              content: contentCtr.text.trim(),
                            );
                            await CloudServices().addNotifications(model);
                            Navigator.pop(context);
                          },
                          child: customText(
                            text: 'Confirm',
                            fs: 14,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: customText(
                text: 'Publish Notification',
                fs: 16,
                fw: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
