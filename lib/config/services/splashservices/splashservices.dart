



import 'dart:async';

import 'package:chat/config/route/routenames.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class SplashServices{

  static ischange_screen(BuildContext context)async{
    final user = FirebaseAuth.instance.currentUser;
     Timer.periodic(Duration(seconds: 6),(_){
       if(user == null){
         Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
       }else{
         Navigator.pushReplacementNamed(context, RouteNames.homescreen);
       }

    });
  }
}