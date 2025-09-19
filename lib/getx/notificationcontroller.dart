


import 'package:chat/allpaths.dart';
import 'package:chat/repository/notificationrepo/sendnotfication.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController{
  RxString messageid = "".obs;
  RxBool visible = false.obs;
  final titlecontroller = TextEditingController().obs;
  final bodycontroller = TextEditingController().obs;
  RxBool loading = false.obs;

  showvisible(){
    visible.value = !visible.value;
  }
  hidevisisble(){
    visible.value = false;
  }

  addmessageid(message){
    messageid.value = message;
  }
  deletemessage()async{
    NotificationSavedata().deletenotification(messageid.value);
  }

  final SendNotification sendNotification = SendNotification();

  void sendnotification(String serverkey)async{
    loading.value = true;
    try{
      await sendNotification.sendnotifi(title: titlecontroller.value.text, message: bodycontroller.value.text, serverkey: serverkey);
      loading.value = false;

    }catch(e){
      loading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

}