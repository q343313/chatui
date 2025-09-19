

import 'package:chat/allpaths.dart';
import 'package:chat/bloc/updatedbloc/profile_bloc.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:characters/characters.dart';

class Editprofilescreens extends StatefulWidget {
  const Editprofilescreens({super.key});

  @override
  State<Editprofilescreens> createState() => _EditprofilescreensState();
}

class _EditprofilescreensState extends State<Editprofilescreens> {
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updatedprofile();
  }
  String countrycode = "";

  void updatedprofile()async{
    var pref =await SharedPreferences.getInstance();
    usernamecontroller.text = pref.getString("username").toString();
    String phone = pref.getString("phone").toString();
    final countrycode2 = phone.characters.take(5);
    countrycode = countrycode2.toString();
    final phonecon  = phone.substring(9,phone.length);
    print(phonecon);
    print(countrycode);
    phonecontroller.text = phonecon;
  }
  final formkey  =GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 38.0),
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                cardwidget(context,
                  "Edit Profile",
                  Column(
                    children: [
                      SizedBox(height: 20,),
                      CustomTextFieldWidget(
                        hint: "username",
                        controller: usernamecontroller,
                        validator: (value)=>AppVallidation.usernamevalidation(value.toString()),
                        func: (value)=>context.read<ProfileBloc>().add(AddUpdatedusername(username: value)),
                      ),
                      SizedBox(height: 10,),
                      CustomUpdatedPhonetextfield(phonecontroller: phonecontroller,countrycode: countrycode,),
                      SizedBox(height: 40,),
                      ElevatedButton(onPressed: (){
                        if(formkey.currentState!.validate()){
                          context.read<ProfileBloc>().add(UpdatedProfile());
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreens()));
                        }
                      }, child: Text("Updated profile",style: Theme.of(context).textTheme.bodyLarge,))
                    ],
                  )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class CustomUpdatedPhonetextfield extends StatelessWidget {
  const CustomUpdatedPhonetextfield({super.key,required this.phonecontroller,required this.countrycode});
  final TextEditingController phonecontroller;
  final String countrycode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: InkWell(
            onTap: (){
              showCountryPicker(
                  countryListTheme: CountryListThemeData(
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.carddarkmode
                          : AppColors.cardlightmode,
                      padding: EdgeInsets.all(20)
                  ),
                  context: context,
                  onSelect: (Country value){
                    String countrycode = "${value.flagEmoji} +${value.phoneCode}";
                    context.read<ProfileBloc>().add(AddUpdatedCountryCode(countrycode: countrycode));
                  });
            },
            child: BlocBuilder<ProfileBloc, ProfileStates>(
              buildWhen: (current,privies)=>current.counrtcode != privies.counrtcode,
              builder: (context, state) {
                print("Rebuild");
                String countr = state.counrtcode == ""?countrycode:state.counrtcode;
                return Container(
                  width: 80,
                  height: 50,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white)
                  ),
                  child: Center(child: AutoSizeText(state.counrtcode == ""||state.counrtcode.isEmpty?countrycode:state.counrtcode,style:Theme.of(context).textTheme.titleSmall,)),
                );
              },
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: CustomTextFieldWidget(
            hint: "3**********",
            validator: (value)=>AppVallidation.phonenumbervaldation(value.toString()),
            controller: phonecontroller,
            func: (value)=>context.read<ProfileBloc>().add(AddUpdatedPhoneNumber(phonenumber: value)),
          ),
        ),
      ],
    );
  }
}