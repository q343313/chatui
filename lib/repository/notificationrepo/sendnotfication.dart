


import 'dart:convert';

import 'package:chat/allpaths.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart'as http;

class SendNotification{
  ApiImplement apiImplement = ApiImplement();

  String urls = "https://fcm.googleapis.com/v1/projects/chatapp-ba1cb/messages:send";
  String apptoken = "eag0tnMRQ4GxhE8z66Oyi-:APA91bFx5XBS1n1FPDFkSOH-5RpfpnjuZAIiKPRPauYrCqpdaVYydb8xgoo0MHLvjbz-aL8z-hKR5uWPiu2Glh0RPJLJNnmf4yxIz__WvQ1WmeQtvxlEGs0";

  Future<void>sendnotifi({required String title, required String message, required String serverkey,})async{
    try {

      Map<String,dynamic>body = {
        "message":{
          "token":apptoken,
          "notification":{
            "title":title,
            "body":message
          },
          "data":{
            "next":"message"
          }
        }
      };
      var header = {
        "Authorization":"Bearer $serverkey}",
        "Content-Type":"application/json"
      };

      final response = await apiImplement.postapidata(urls, jsonEncode(body), header);
      return response;

    }catch(e){
      Get.snackbar("Error",e.toString());
      print(e.toString());
    }

  }

}