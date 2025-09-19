
import 'package:bloc/bloc.dart';
import 'package:chat/data/firebaseauthentication/firebaseauthentication.dart';
import 'package:chat/utils/enums/enum.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'login_event.dart';
part 'login_state.dart';


class LoginBloc extends Bloc<LoginEvent,LoginStates>{
  final FirebaseAuthentication firebaseAuthentication;
  LoginBloc(this.firebaseAuthentication):super(LoginStates()){
    on<AddUserPassword>(_addpassword);
    on<AddUserEmail>(_addemail);
    on<LoginUserAccount>(_loginuser);
    on<ResetLoginStates>(_resetstates);
  }

  _addemail(AddUserEmail event,Emitter<LoginStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _addpassword(AddUserPassword event,Emitter<LoginStates>emit){
    emit(state.copyWith(password: event.password));
  }

  _loginuser(LoginUserAccount event,Emitter<LoginStates>emit)async{
  emit(state.copyWith(loginEnum: LoginEnum.loading));
  try{

    await firebaseAuthentication.loginuseraccount(state.email, state.password);
    var pref = await SharedPreferences.getInstance();
    pref.setString("email", state.email);
    pref.setString("password", state.password);
    emit(state.copyWith(loginEnum: LoginEnum.success,message: "USer login succesfully"));

  }on FirebaseAuthException catch(e){
    if(e.code == "invalid-credential"){
      emit(state.copyWith(loginEnum: LoginEnum.notexists,message: e.code.toString()));
    }else{
      emit(state.copyWith(loginEnum: LoginEnum.failure,message: e.code.toString()));
    }
  }
  }


  _resetstates(ResetLoginStates event,Emitter<LoginStates>emit){
    emit(state.copyWith(email: "",password: "",message: "",loginEnum: LoginEnum.initial));
  }
}
