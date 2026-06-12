import 'dart:developer';

import 'package:auto_risk/model/auth_model.dart';
import 'package:auto_risk/model/edit_model.dart';
import 'package:auto_risk/model/mechanic_details_model.dart';
import 'package:auto_risk/model/notification_model.dart';
import 'package:auto_risk/model/request_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CloudServices {
  Future<void> addUserDetails(AuthModel model, String uid) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        "name": model.name,
        "number": model.number,
        "email": model.email,
        "location": model.location,
        "uid": model.uid,
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> editUserDetails(EditModel model, String uid) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        "name": model.name,
        "number": model.number,
        "email": model.email,
        "location": model.location ?? '',
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addRequestDetails(RequestModel model, String uid) async {
    try {
      await FirebaseFirestore.instance.collection("requestDetails").add({
        "name": model.name,
        "email": model.email,
        "number": model.number,
        "location": model.location ?? '',
        "issues": model.issue ?? '',
        "details": model.details ?? '',
        "uid": model.uid ?? '',
        "date": FieldValue.serverTimestamp(),
        "status": 0,
        "ismMechanicAccept": 0,
        "mechUid": "",
        "mechName": "No one is take the work",
        "paid": 0,
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<bool> acceptRequestDetails(
    String requestId,
    String mechanicUid,
  ) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection("requestDetails")
          .doc(requestId)
          .get();

      // Already accepted
      if (doc["ismMechanicAccept"] == 1) {
        return false;
      }
      final mechDoc = await FirebaseFirestore.instance
          .collection("mechanics")
          .doc(mechanicUid)
          .get();
      await doc.reference.update({
        "ismMechanicAccept": 1,
        "mechUid": mechanicUid,
        "mechName": mechDoc["name"],
        "finalCost": "",
        "paid": 0,
      });

      return true;
    } catch (e) {
      log(e.toString());
    }
    return false;
  }

  Future<void> addMechanicDetails(AuthModel model, String uid) async {
    try {
      await FirebaseFirestore.instance.collection('mechanics').doc(uid).set({
        "name": model.name,
        "number": model.number,
        "email": model.email,
        "location": model.location,
        "uid": model.uid,
        "isAdminAccept": 0,
        "isDetailsCompleted": 0,
        "workShopName": '',
        "workShopAddress": '',
        "experience": '',
        "idProof": '',
        "specailizations": '',
        "createdAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> updateMechanicDetails(
    MechanicDetailsModel model,
    String uid,
  ) async {
    try {
      await FirebaseFirestore.instance.collection('mechanics').doc(uid).update({
        "workShopName": model.workShopName,
        "workShopAddress": model.workShopAddress,
        "experience": model.experience,
        "idProof": model.idProof,
        "specailizations": model.specializations,
        "isDetailsCompleted": model.isdetailsCompleted,
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addAdminDetails(AuthModel model, String uid) async {
    try {
      await FirebaseFirestore.instance.collection('admin').doc(uid).set({
        "name": model.name,
        "number": model.number,
        "email": model.email,
        "location": model.location,
        "uid": model.uid,
      });
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> acceptMechanics(String uid) async {
    try {
      await FirebaseFirestore.instance.collection('mechanics').doc(uid).update({
        "isAdminAccept": 1,
      });
      log('updated');
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> rejectMechanics(String uid) async {
    try {
      await FirebaseFirestore.instance.collection('mechanics').doc(uid).update({
        "isAdminAccept": -1,
      });
      log('updated');
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addNotifications(NotificationModel model) async {
    try {
      await FirebaseFirestore.instance
          .collection('notificatios')
          .add(model.toJson());
      log('updated');
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> deleteNotifications(String notId) async {
    try {
      await FirebaseFirestore.instance
          .collection('notificatios')
          .doc(notId)
          .delete();
      log('updated');
    } catch (e) {
      log(e.toString());
    }
  }
}
