

import '../../allpaths.dart';

part 'signup_event.dart';
part 'signup_state.dart';


class SignupBloc extends Bloc<SignupEvent,SignupStates>{
  final  FirebaseAuthentication firebaseAuthentication;
  SignupBloc(this.firebaseAuthentication):super(SignupStates()){
    on<ChangeUserDateofBirth>(adddateofbirth);
    on<ChangePhoneNumber>(addphone);
    on<ChangeUserName>(addusername);
    on<ChangePassword>(addpassword);
    on<ChangeEmail>(addemail);
    on<AddCountryCode>(addcountrycode);
    on<AddUserImage>(addimages);
    on<SignupUserAccount>(createuseraccount);
    on<ResetSignupStates>(resetstates);
    on<LogoutUserAccount>(logoutuser);
  }

  addemail(ChangeEmail event,Emitter<SignupStates>emit){
    emit(state.copyWith(useremail: event.email));
  }

  addpassword(ChangePassword event,Emitter<SignupStates>emit){
    emit(state.copyWith(password: event.password));
  }

  addusername(ChangeUserName event,Emitter<SignupStates>emit){
    emit(state.copyWith(username: event.username));
  }

  addimages(AddUserImage event,Emitter<SignupStates>emit){
    emit(state.copyWith(images: event.images));
  }

  addcountrycode(AddCountryCode event,Emitter<SignupStates>emit){
    emit(state.copyWith(countrycode: event.countrycode));
  }

  addphone(ChangePhoneNumber event,Emitter<SignupStates>emit){
    emit(state.copyWith(phone: event.phone));
  }

  adddateofbirth(ChangeUserDateofBirth event,Emitter<SignupStates>emit){
    emit(state.copyWith(dateTime: event.dateTime));
  }


  createuseraccount(SignupUserAccount event,Emitter<SignupStates>emit)async{
  emit(state.copyWith(signupEnum: SignupEnum.loading));
  try{

    final phonenumer = "${state.countrycode}${state.phone}";
    final dateofbirth = "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}";

    await firebaseAuthentication.signupuser(state.useremail, state.password);
    var pref = await SharedPreferences.getInstance();
    pref.setString("username", state.username);
    pref.setString("email", state.useremail);
    pref.setString("password", state.password);
    pref.setString("phone", phonenumer);
    pref.setString("dof", dateofbirth);
    pref.setString("image", state.images);
    emit(state.copyWith(signupEnum: SignupEnum.success,message: "User Account created succesfully"));
    print("The Usr States is ${state.signupEnum}");

  }on FirebaseAuthException catch(e){
    if(e.code == "email-already-in-use"){
      emit(state.copyWith(signupEnum: SignupEnum.exists,message: e.code.toString()));
    }else{
      emit(state.copyWith(signupEnum: SignupEnum.failure,message: e.code.toString()));
    }
  }
  }

  resetstates(ResetSignupStates event,Emitter<SignupStates>emit){
    emit(state.copyWith(countrycode: "🇵🇰 +92",useremail: "",username: "",phone: "",password: "",images: "",dateTime: DateTime.now(),signupEnum: SignupEnum.initial));
  }


  logoutuser(LogoutUserAccount event,Emitter<SignupStates>emit)async{
    try{
      await firebaseAuthentication.logoutuser();
      emit(state.copyWith(message: "User logout succesfully"));
    }on FirebaseAuthException catch(e){
      emit(state.copyWith(message: "Logout user failed"));
    }
  }


}


