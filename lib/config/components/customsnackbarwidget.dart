


import 'package:another_flushbar/flushbar.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:chat/config/domains/appcolors.dart';
import 'package:flutter/material.dart';

class CustomSnackbarwidget{

  static awesomewidget({
    required BuildContext context,
    required String title,
    required String message,
    required ContentType contentType,
}){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: AwesomeSnackbarContent(
            title: title,
            message: message,
            contentType: contentType,
        )));
}

static flushbarwidget({
  required BuildContext context,
  required String title,
  required String message,
  Color?color
}){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Flushbar(
          title: title,
          message: message,
          borderRadius: BorderRadius.all(Radius.circular(20)),
          backgroundColor: color??AppColors.containerlightmode,
        )));
}

}