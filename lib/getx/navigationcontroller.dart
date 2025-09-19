


import 'package:chat/allpaths.dart';
import 'package:get/get.dart';
import '../views/navigationscreens/addscreens/addscreens.dart';
import '../views/navigationscreens/mainscreens/mainscreens.dart';
import '../views/navigationscreens/menuscreens/menuscreens.dart';
import '../views/navigationscreens/settingscreen/settingscreens.dart';

class NavigationController extends GetxController{
  RxInt index = 2.obs;

  RxList<Widget>screens = [Menuscreens(), Addscreens(), Mainscreens(), Settingscreens(), Profilescreens()].obs;

  change_screen(value){
    index.value = value;
  }
}