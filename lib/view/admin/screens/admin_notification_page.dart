import 'package:auto_risk/core/constands/colors.dart';
import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:auto_risk/core/services/cloud_services.dart';
import 'package:auto_risk/view/admin/screens/add_notification_page.dart';
import 'package:auto_risk/view/admin/screens/admin_profile_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdminNotificationPage extends StatelessWidget {
  const AdminNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/AutoResQ.png', width: 130),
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
              sh(12),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("notificatios")
                    .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  }

                  final notifications = asyncSnapshot.data!.docs;
                  if (notifications.isEmpty) {
                    return Center(child: customText(text: 'No notifications'));
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final heading = notifications[index]["heading"];
                      final content = notifications[index]["content"];
                      return InkWell(
                        onLongPress: () async {
                          showCupertinoDialog(
                            context: context,
                            builder: (context) {
                              return CupertinoAlertDialog(
                                content: customText(
                                  text:
                                      'Are you sure you want to delete this notification',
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
                                      color: Colors.black,
                                    ),
                                  ),
                                  MaterialButton(
                                    onPressed: () async {
                                      final notId = notifications[index].id;
                                      await CloudServices().deleteNotifications(
                                        notId,
                                      );
                                      Navigator.pop(context);
                                    },
                                    child: customText(
                                      text: 'Delete',
                                      fs: 14,
                                      color: AppColors.primaryRed,
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    // offset: Offset(1.5, 1.5),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  customText(
                                    text: heading,
                                    fs: 18,
                                    fw: FontWeight.bold,
                                  ),
                                  sh(6),
                                  customText(
                                    text: content,
                                    fs: 14,
                                    color: Color.fromRGBO(63, 63, 63, 1),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNotificationPage()),
          );
        },
        child: Icon(Icons.add, color: Colors.white, size: 40),
      ),
    );
  }
}
