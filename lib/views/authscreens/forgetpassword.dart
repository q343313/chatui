

import 'package:auto_size_text/auto_size_text.dart';
import 'package:chat/allpaths.dart';
import 'package:chat/bloc/resetbloc/reset_bloc.dart';
import 'package:chat/config/route/routenames.dart';
import 'package:chat/views/authscreens/createaccountscreens/signupscreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../config/components/customtextfield.dart';
import '../../config/components/customwuthwidget.dart';


class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword>with TickerProviderStateMixin {
  late ResetBloc resetBloc;
  
  TextEditingController emailcontroller = TextEditingController();
  late AnimationController controller;
  final formkey = GlobalKey<FormState>();
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    resetBloc = ResetBloc(getIt());
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocProvider(
  create: (context) => resetBloc,
  child: Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: height * 0.02),
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                cardwidget(
                  context,
                  "Reset Password",
                  Column(
                    children: [
                      SizedBox(height: 30,),
                      BlocBuilder<ResetBloc, ResetStates>(
                      builder: (context, state) {
                        return CustomTextFieldWidget(
                        label: "email".tr,
                        hint: "******@***gmail.com",
                        controller: emailcontroller,
                        validator: (value)=>AppVallidation.emailvalidation(value.toString()),
                        func: (value)=>context.read<ResetBloc>().add(AddResetEmail(email: value)),
                        preffixicon: Icon(Icons.email),
                      );
  },
),
                      SizedBox(height: 40,),
                      ForgetActionButton(emailcontroller: emailcontroller,controller: controller,formkey: formkey,),
                      SizedBox(height: 10,),
                      CustomAuthButton(text: "Don't have account?", buttoname: "Signup", callback: (){
                        Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
                      })
                    ],
                  )
                )
              ],
            ),
          ),
        ),
      ),
    ),
);
  }
}

class ForgetActionButton extends StatelessWidget {
  const ForgetActionButton({
    super.key,
    required this.controller,
    required this.emailcontroller,
    required this.formkey
  });

  final TextEditingController emailcontroller;
  final AnimationController controller;
  final GlobalKey<FormState>formkey;

  @override
  Widget build(BuildContext context) {
    final fontsize = MediaQuery.of(context).size.width * 0.025;
    return BlocListener<ResetBloc, ResetStates>(
      listener: (context, state) {
        if(state.resetEnum == ResetEnum.success){
          context.read<ResetBloc>().add(ResetResetStates());
          CustomSnackbarwidget.flushbarwidget(context: context, title: "Email Send", message: state.message.toString());
          Navigator.pushReplacementNamed(context, RouteNames.loginscreen);
          emailcontroller.clear();
          print("User Account Creted Succesfully");

        }else if(state.resetEnum == ResetEnum.failure){
          context.read<ResetBloc>().add(ResetResetStates());
          CustomSnackbarwidget.flushbarwidget(context: context, title: "Email send Failed", message: state.message.toString(),color: Colors.red);
          emailcontroller.clear();


        }
      },
      child: BlocBuilder<ResetBloc, ResetStates>(
        builder: (context, state) {
          return SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: (){
              if(formkey.currentState!.validate()){
                context.read<ResetBloc>().add(ResetEmailSend());
              }
            },
                child:BlocBuilder<ResetBloc,ResetStates>(builder: (context,state){
                  switch(state.resetEnum){
                    case ResetEnum.loading:
                      return SpinKitFadingCircle(
                        controller: controller,
                        color: Colors.white,
                      );
                    case ResetEnum.failure:
                    case ResetEnum.success:
                    case ResetEnum.initial:
                      return AutoSizeText("Login",minFontSize: 20,maxFontSize: 25,style: Theme.of(context).textTheme.bodyLarge,);
                  }
                }) ),
          );
        },
      ),
    );
  }
}

