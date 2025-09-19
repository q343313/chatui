


import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationSavedata{

  final database = FirebaseFirestore.instance.collection("notifications");

  addnotificationinfirebase(RemoteMessage message)async{
    await database.add({
      "title":message.notification!.title,
      "body":message.notification!.body,
      "data":jsonEncode(message.data),
      "datetime":message.sentTime,
      "image":"@mipmap/ic_launcher"
    });
  }


  deletenotification(messageid)async{
  await database.doc(messageid).delete();
  }

}