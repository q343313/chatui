


import 'package:chat/config/services/splashservices/splashservices.dart';
import 'package:chat/data/notificationdata/notificationservecies.dart';
import 'package:chat/utils/imagespaths.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math'as math;

class Splashscreens extends StatefulWidget {
  const Splashscreens({super.key});

  @override
  State<Splashscreens> createState() => _SplashscreensState();
}

class _SplashscreensState extends State<Splashscreens>with TickerProviderStateMixin{
  late AnimationController controller;
  late AnimationController sizecontroller;
  late Animation sizeanimation;
  late Animation textanimation;
  final NotificationServer notificationServer = NotificationServer();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    notificationServer.init();
    notificationServer.getpermission();
    notificationServer.getservertoken().then((value)=>print(value));
    notificationServer.refreashtoken();
    notificationServer.firebaseinit();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
    sizecontroller = AnimationController(vsync: this,duration: Duration(seconds: 6));
    sizeanimation = Tween(begin: 0.0,end: 300.0).animate(sizecontroller);
    textanimation  = Tween(begin: 0.0,end: 30.0).animate(sizecontroller);
    SplashServices.ischange_screen(context);
    sizecontroller.addListener(()=>setState(() {}));
    sizecontroller.forward();

  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    sizecontroller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final widht = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          AnimatedBuilder(
              animation: controller,
              builder: (context,Widget?child){
                return Transform.rotate(angle: controller.value * 2.0 *math.pi,child: child, );
              },child: Image(image: AssetImage(AppImages.splashimage),width: sizeanimation.value,height: sizeanimation.value,),)
          ],
        ),
      ),
      floatingActionButton:Text("Chat App",style: TextStyle(fontSize: textanimation.value),) ,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
