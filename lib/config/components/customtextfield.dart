

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextFieldWidget extends StatelessWidget {

  final TextEditingController?controller;
  final FocusNode?focusNode;
  final String?label;
  final String?hint;
  final TextInputType textInputType;
  final Function(String)?func;
  final Icon?preffixicon;
  final  IconButton?suffixicon;
  final Function()? onTap;
  final String? Function(String?)? validator;
  final bool onstracttext;
  const CustomTextFieldWidget({
    super.key,
    this.textInputType = TextInputType.text,
    this.focusNode,
    this.controller,
    this.suffixicon,
    this.preffixicon,
    this.hint,
    this.label,
    this.func,
    this.onTap,
    this.validator,
    this.onstracttext = false
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.bodySmall,
      onTap:onTap ,
      validator: validator,
      onChanged: func,
      controller: controller,
      focusNode: focusNode,
      obscureText: onstracttext,
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.white)
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.white)
          ),
          label:label == "" && label!.isEmpty?null:Text(label??"",style: Theme.of(context).textTheme.titleSmall,),
          hintText: hint,
          hintStyle: Theme.of(context).textTheme.titleSmall,
          prefixIcon: preffixicon,
          suffixIcon: suffixicon
      ),

    );
  }
}