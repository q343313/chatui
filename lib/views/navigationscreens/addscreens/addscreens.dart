
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Addscreens extends StatefulWidget {
  const Addscreens({super.key});

  @override
  State<Addscreens> createState() => _AddscreensState();
}

class _AddscreensState extends State<Addscreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Screens"),
        automaticallyImplyLeading: false,
      ),
    );
  }
}
