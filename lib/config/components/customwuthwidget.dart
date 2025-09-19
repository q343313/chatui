

import 'package:auto_size_text/auto_size_text.dart';
import 'package:chat/bloc/defaultbloc/default_bloc.dart';
import 'package:chat/bloc/signupbloc/signup_bloc.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../utils/imagespaths.dart';
import '../domains/appcolors.dart';
import '../vallidations/appvalidations.dart';
import 'customtextfield.dart';

class CustomAuthButton extends StatelessWidget {
  const CustomAuthButton({super.key,required this.text,required this.buttoname,required this.callback});

  final String text;
  final String buttoname;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    final heigth = MediaQuery.of(context).size.height;
    final width= MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider()),
            AutoSizeText("OR",style: Theme.of(context).textTheme.bodyLarge,),
            Expanded(child: Divider()),
          ],
        ),

        SizedBox(height:heigth * 0.002 ,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(backgroundImage: AssetImage(AppImages.googleimage),),
            SizedBox(width: width * 0.01,),
            CircleAvatar(backgroundImage: AssetImage(AppImages.phoneimage),)
          ],
        ),
        SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AutoSizeText(text,maxFontSize: 19,minFontSize: 15,style: Theme.of(context).textTheme.bodyMedium,),
            TextButton(onPressed: callback, child: AutoSizeText(buttoname,maxFontSize: 19,minFontSize: 15,style: TextStyle(color: AppColors.containerlightmode,fontSize: width * 0.025,fontFamily: "bold"),))
          ],
        )
      ],
    );
  }
}


Widget buildcheckbox(BuildContext context){
  return BlocBuilder<DefaultBloc, DefaultStates>(
    buildWhen: (prievies,current)=>prievies.oncheckbox != current.oncheckbox,
  builder: (context, state) {
    return InkWell(
      onTap: (){
        context.read<DefaultBloc>().add(ShowCheckBox());
      },
      child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(value: state.oncheckbox, onChanged: (value){}),
        Column(
          children: [
            Wrap(
              children: [
                AutoSizeText(
                  "I agree to accept term condition\nand privacy policy of this app",
                  minFontSize: 10,maxFontSize: 14,style: Theme.of(context).textTheme.bodySmall,)
              ],
            )
          ],
        )
      ],
        ),
    );
  },
);
}


class CustomPhonetextfield extends StatelessWidget {
  const CustomPhonetextfield({super.key,required this.phonecontroller});
 final TextEditingController phonecontroller;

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
                      context.read<SignupBloc>().add(AddCountryCode(countrycode: countrycode));
                  });
            },
            child: BlocBuilder<SignupBloc, SignupStates>(
              buildWhen: (preivies,current)=>preivies.countrycode != current.countrycode,
            builder: (context, state) {
                print("Rebuild");
              return Container(
              width: 80,
              height: 50,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white)
              ),
              child: Center(child: AutoSizeText(state.countrycode,style:Theme.of(context).textTheme.titleSmall,)),
            );
  },
),
          ),
        ),
        Expanded(
          flex: 5,
          child: CustomTextFieldWidget(
            label: "phone".tr,
            hint: "3**********",
            validator: (value)=>AppVallidation.phonenumbervaldation(value.toString()),
            controller: phonecontroller,
            func: (value)=>context.read<SignupBloc>().add(ChangePhoneNumber(phone: value)),
          ),
        ),
      ],
    );
  }
}



Widget cardwidget(BuildContext context,String title,Widget child){
  return Card(
    color: Theme.of(context).brightness == Brightness.dark
        ? AppColors.carddarkmode
        : AppColors.cardlightmode,
    child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(height: 10,),
            AutoSizeText(
              maxFontSize: 35,
              minFontSize: 28,
              title,style: Theme.of(context).textTheme.headlineLarge,),
            child,
          ],
        )),
  );
}