


import 'dart:convert';
import 'dart:math';

import 'package:chat/data/firebasedata/notificationdatasave.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServer {
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  init(){
    AndroidInitializationSettings androidInitializationSettings = AndroidInitializationSettings("@mipmap/ic_launcher");
    DarwinInitializationSettings darwinInitializationSettings = DarwinInitializationSettings();
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: darwinInitializationSettings
    );

    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response){
        if(response.payload != null && response.payload!.isNotEmpty){
           Map<String,dynamic>mappayload = jsonDecode(response.payload!);
          handlenotification(mappayload);
        }
      }
    );
  }

  Future<void>getpermission()async{
    NotificationSettings notificationSettings = await firebaseMessaging.requestPermission(
      sound: true,
      announcement: true,
      alert: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      providesAppNotificationSettings: true,
      provisional: true,
    );

    if(notificationSettings.authorizationStatus == AuthorizationStatus.authorized){
      print("Authorixed notifcation");
    }else if(notificationSettings.authorizationStatus == AuthorizationStatus.provisional){
      print("Providional messge");
    }else{
      print("No Notification occure");
    }
  }

  Future<String>getservertoken()async{
    String? token = await firebaseMessaging.getToken();
    return token!;
  }

  refreashtoken(){
    firebaseMessaging.onTokenRefresh.listen((vle)=>print(vle));
  }

  firebaseinit()async{
    FirebaseMessaging.onMessage.listen((message){
      print(message.notification!.title.toString());
      print(message.notification!.body.toString());
      NotificationSavedata().addnotificationinfirebase(message);
      shownotification(message);
    });
  }

  Future<void>shownotification(RemoteMessage message)async{

    AndroidNotificationChannel androidNotificationChannel  = AndroidNotificationChannel("my_channel_id", "My Channel id",importance: Importance.max);
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
        androidNotificationChannel.id.toString()
        , androidNotificationChannel.name.toString(),
    importance: Importance.high,
    priority: Priority.high,
    icon: "@mipmap/ic_launcher",
      ticker: "ticker",
    );

    DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBanner: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );

    final noid = Random().nextInt(1000);
    final String payload = jsonEncode(message.data);

    await flutterLocalNotificationsPlugin.show(
        noid,
        message.notification!.title.toString(),
        message.notification!.body.toString(),
        payload: payload,
        notificationDetails);
  }

  Future<void>handlenotification(Map<String,dynamic>payload)async{
    if(payload["next"] == "message"){

    }
  }

  Future<void>setbackgroundmessage()async{
    RemoteMessage?initialmessage = await firebaseMessaging.getInitialMessage();
    if(initialmessage != null){
      handlenotification(initialmessage.data);
      // NotificationSavedata().addnotificationinfirebase(initialmessage);
    }
  }
}