


import 'package:chat/config/route/routenames.dart';
import 'package:chat/views/authscreens/createaccountscreens/signupscreens.dart';
import 'package:chat/views/authscreens/forgetpassword.dart';
import 'package:chat/views/authscreens/loginscreens.dart';
import 'package:chat/views/homescreens/homescreens.dart';
import 'package:chat/views/splashscreens/splashscreens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Routes{
  static Route<dynamic>ongenerateroute(RouteSettings setting){
    switch(setting.name){
      case RouteNames.splashscreen:
        return MaterialPageRoute(builder: (_)=>Splashscreens());
      case RouteNames.signupscreen:
        return MaterialPageRoute(builder: (_)=>Signupscreens());
      case RouteNames.loginscreen:
        return MaterialPageRoute(builder: (_)=>Loginscreens());
      case RouteNames.resetpassword:
        return MaterialPageRoute(builder: (_)=>Forgetpassword());
      case RouteNames.homescreen:
        return MaterialPageRoute(builder: (_)=>Homescreens());
      case _:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("No Route Found",)
                ],
              ),
            ),
          );
        });
    }
  }
}