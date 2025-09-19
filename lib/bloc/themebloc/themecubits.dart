


import 'package:bloc/bloc.dart';
import 'package:chat/bloc/themebloc/themestates.dart';

class ThemeCubit extends Cubit<ThemeStates>{
  ThemeCubit():super(LightThemeStates());

  toggletheme(){
    if(state is LightThemeStates){
      emit(DarkThemeStates());
    }else{
      emit(LightThemeStates());
    }
  }

  lighttheme(){
    if(state is DarkThemeStates){
      emit(LightThemeStates());
    }else {
      emit(LightThemeStates());
    }
  }

  darktheme(){
    if(state is LightThemeStates){
      emit(DarkThemeStates());
    }else{
      emit(DarkThemeStates());
    }
  }

}