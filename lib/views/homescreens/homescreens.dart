

import 'package:chat/getx/navigationcontroller.dart';
import 'package:chat/views/navigationscreens/addscreens/addscreens.dart';
import 'package:chat/views/navigationscreens/mainscreens/mainscreens.dart';
import 'package:chat/views/navigationscreens/menuscreens/menuscreens.dart';
import 'package:chat/views/navigationscreens/profilescreens/profilescreens.dart';
import 'package:chat/views/navigationscreens/settingscreen/settingscreens.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../allpaths.dart';

class Homescreens extends StatefulWidget {
  const Homescreens({super.key});

  @override
  State<Homescreens> createState() => _HomescreensState();
}

class _HomescreensState extends State<Homescreens> {
  final NavigationController navigationController = Get.put(NavigationController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        items: [
          FaIcon(FontAwesomeIcons.dropbox,color: Colors.white,),
          FaIcon(FontAwesomeIcons.add,color: Colors.white,),
          FaIcon(FontAwesomeIcons.home,color: Colors.white,),
          Icon(CupertinoIcons.settings,color: Colors.white,),
          Icon(CupertinoIcons.person_alt,color: Colors.white,)
        ],
        backgroundColor: Theme.of(context).brightness== Brightness.dark
        ? AppColors.scaffolddarkmode
        : AppColors.scaffoldlightmode,
        color: Theme.of(context).brightness== Brightness.dark
            ? AppColors.carddarkmode
            : AppColors.cardlightmode,
        index: navigationController.index.value,
        onTap: (value)=>navigationController.change_screen(value)
        // buttonBackgroundColor: AppColors.containerlightmode
      ),
      body: Obx(()=>IndexedStack(
        index: navigationController.index.value,
        children: navigationController.screens,
      ),)
    );
  }
}
