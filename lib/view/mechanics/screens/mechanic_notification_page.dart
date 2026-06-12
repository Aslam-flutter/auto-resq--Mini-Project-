import 'package:auto_risk/core/constands/costom_text.dart';
import 'package:auto_risk/core/constands/sized.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MechanicNotificationPage extends StatelessWidget {
  const MechanicNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/AutoResQ.png', width: 120),
              sh(20),
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("notificatios")
                    .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  final notifications = asyncSnapshot.data!.docs;
                  if (notifications.isEmpty) {
                    return Center(child: customText(text: "No notifications"));
                  }
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final heading = notifications[index]["heading"] ?? '';
                      final content = notifications[index]["content"] ?? '';
                      return Column(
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
                                  // 'Currently, no mechanic is available for your request. Please try again later.',
                                  fs: 14,
                                  color: Color.fromRGBO(63, 63, 63, 1),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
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
    );
  }
}
