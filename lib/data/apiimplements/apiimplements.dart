


import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:chat/data/apiimplements/apiservices.dart';
import 'package:chat/data/appexceptions/exceptionstype.dart';
import 'package:http/http.dart'as http;

class ApiImplement extends ApiServices{
  @override
  Future deleteapidata(String urls)async{
    dynamic jsondata;
    try {

      final respojnse = await http.delete(Uri.parse(urls));
      jsondata = retureresponse(respojnse);

    }on SocketException{
      throw NoInernetExceptione("");
    }
    return jsondata;
  }

  @override
  Future getapidata(String urls)async{
    dynamic jsondata;
    try{
      final response = await http.get(Uri.parse(urls));
      jsondata = retureresponse(response);

    }on SocketException{
      throw NoInernetExceptione("");
    }on TimeoutException{
      throw RequestTimeoutexception("");
    }
    return jsondata;
  }

  @override
  Future postapidata(String urls, data, header)async{
    dynamic jsondata;
   try{
     final response = await http.post(Uri.parse(urls),body: data,headers: header);
     jsondata = retureresponse(response);

   }on SocketException{
     throw NoInernetExceptione("");
   }on TimeoutException{
     throw RequestTimeoutexception("");
   }
   return jsondata;
  }


  static retureresponse(http.Response response){
    switch(response.statusCode){
      case 200:
      case 201:
        final data  = jsonDecode(response.body);
        return data;
      case 400:
        throw BadRequestException("");
      case 401:
        throw UnAuthorizedException("");
      case 403:
        throw ForbidenExceptione("");
      case 404:
        throw UserNotFoundExceptione("");
      case 408:
        throw RequestTimeoutexception("");
      case _:
        throw DefaultExceptione("");
    }
  }

}