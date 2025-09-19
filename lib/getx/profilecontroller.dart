


import 'dart:io';

import 'package:chat/allpaths.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController{
  RxString username = "".obs;
  RxString image = "".obs;
  RxString email ="".obs;
  RxString password = "".obs;
  RxString phone = "".obs;
  RxString dof  = "".obs;

  getprofildata()async{
    try{
      var pref = await SharedPreferences.getInstance();
      username.value= pref.getString("username").toString();
      email.value = pref.getString("email").toString();
      password.value = pref.getString("password").toString();
      phone.value = pref.getString("phone").toString();
      dof.value = pref.getString("dof").toString();
      image.value = pref.getString("image").toString();

    }on SocketException{
      Get.snackbar("Error ", "No Internet Exception");
    }catch(e){
      Get.snackbar("Error", "Something Wrong");
    }
  }

}