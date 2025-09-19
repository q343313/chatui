
import 'dart:io';

import 'package:chat/allpaths.dart';
import 'package:chat/getx/notificationcontroller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Menuscreens extends StatefulWidget {
  const Menuscreens({super.key});

  @override
  State<Menuscreens> createState() => _MenuscreensState();
}

class _MenuscreensState extends State<Menuscreens>with TickerProviderStateMixin {
  late AnimationController controller;
  String servertoken = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getserverkey();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }
  final collection = FirebaseFirestore.instance.collection("notifications").snapshots();
  final NotificationController notificationController = Get.put(NotificationController());

  getserverkey()async{
    final getServerToken = GetServerToken();
    final token  = await getServerToken.getserverkey();
    print(token);
    servertoken = token;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Menu Screens"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: (){
            getserverkey();
          }, icon: Icon(Icons.notification_add))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 38.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
              Expanded(child: StreamBuilder(
                  stream: collection,
                  builder: (context,snapshott){
                    if(snapshott.connectionState == ConnectionState.waiting){
                      return Center(
                        child: SpinKitFadingCircle(
                          controller: controller,
                          color: Colors.white,
                        ),
                      );
                    }
                    else if(snapshott.hasError){
                      return Center(
                        child: Text("Error ${snapshott.error}"),
                      );
                    }else if(!snapshott.hasData){
                      return Center(
                        child: Text("No Data Found"),
                      );
                    }else{
                      final data = snapshott.data!.docs;
                      return ListView.builder(itemCount: data.length,
                      itemBuilder: (context,index){
                        final current = data[index];
                        return Dismissible(
                          key: ValueKey(current.id),
                          onDismissed: (Desmis){
                            notificationController.addmessageid(current.id);
                            notificationController.deletemessage();
                          },
                          child: Card(
                            color: AppColors.cardlightmode,
                            child: ListTile(
                              onTap: ()=>notificationController.hidevisisble(),
                              onLongPress: ()=>notificationController.showvisible(),
                              leading: CircleAvatar(
                                backgroundImage:AssetImage(AppImages.splashimage),
                              ),
                              title: AutoSizeText(current["title"],minFontSize: 17,maxFontSize: 23,style: Theme.of(context).textTheme.bodyLarge,),
                              subtitle: AutoSizeText(current["body"],minFontSize: 12,maxFontSize: 17,style: Theme.of(context).textTheme.bodySmall,),
                              trailing: Obx(()=>Visibility(
                                  visible: notificationController.visible.value,
                                  child: IconButton(onPressed: (){
                                    notificationController.addmessageid(current.id);
                                    notificationController.deletemessage();
                                    notificationController.hidevisisble();
                                  }, icon: Icon(Icons.delete,color: Colors.red,)))),
                            ),
                          ),
                        );
                      },);
                    }
                  }
              )),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.cardlightmode,
        onPressed: (){
          sendnotification(context,servertoken);
        },
      child: Icon(Icons.notification_add),),
    );
  }
}

Future<void>sendnotification(BuildContext context,String serverkey)async{
  final NotificationController notificationController = Get.put(NotificationController());
  final formkey = GlobalKey<FormState>();
  return showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          backgroundColor: AppColors.cardlightmode,
          title: Text("Send Notification",style: Theme.of(context).textTheme.bodyLarge,),
          content:SingleChildScrollView(
            child: Obx(()=>Form(
              key: formkey,
              child: Column(
                children: [
                  CustomTextFieldWidget(
                    label: "title",hint: "title",
                    validator: (valu)=>AppVallidation.passwordvallidation(valu.toString()),
                      controller: notificationController.titlecontroller.value,
                  ),
                  SizedBox(height: 10,),
                  CustomTextFieldWidget(
                    label: "message",
                    hint: "message",
                    validator: (valu)=>AppVallidation.passwordvallidation(valu.toString()),
                    controller: notificationController.bodycontroller.value,
                  ),
                ],
              ),
            )),
          ) ,
          actions: [
            TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Cancel",style: TextStyle(color: AppColors.containerlightmode,fontFamily: "bold"),)),
            Obx(()=>TextButton(onPressed: (){
              print(notificationController.bodycontroller.value.text);
              print(serverkey);
              if(formkey.currentState!.validate()){
                notificationController.sendnotification(serverkey);
                notificationController.bodycontroller.value.clear();
                notificationController.titlecontroller.value.clear();
                Navigator.pop(context);
              }
            },
                child:notificationController.loading.value?CircularProgressIndicator(color: Colors.white,): Text("Send",style: TextStyle(color: AppColors.containerdarkmode,fontFamily: "bold",fontSize: 18),)))
          ],
        );
      });
}
