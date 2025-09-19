
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Mainscreens extends StatefulWidget {
  const Mainscreens({super.key});

  @override
  State<Mainscreens> createState() => _MainscreensState();
}

class _MainscreensState extends State<Mainscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Screens"),
        automaticallyImplyLeading: false,
      ),
    );
  }
}
