
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


class Settingscreens extends StatefulWidget {
  const Settingscreens({super.key});

  @override
  State<Settingscreens> createState() => _SettingscreensState();
}

class _SettingscreensState extends State<Settingscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting Screen"),
        automaticallyImplyLeading: false,
      ),
    );
  }
}
