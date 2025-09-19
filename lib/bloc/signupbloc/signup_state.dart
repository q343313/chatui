part of 'signup_bloc.dart';



class SignupStates extends Equatable{
  final String useremail;
  final String images;
  final String password;
  final String username;
  final String phone;
  final DateTime dateTime;
  final SignupEnum signupEnum;
  final String countrycode;
  final String message;

  SignupStates({
    this.signupEnum= SignupEnum.initial,
    this.username = "",
    this.phone = "",
    this.images = "",
    this.message = "",
    this.useremail = "",
    this.password  = "",
    this.countrycode = "🇵🇰 +92",

    DateTime?dateTime
}):dateTime = dateTime??DateTime.now();

  SignupStates copyWith({
    String?useremail,
     String?images,
     String?password,
     String?username,
    String?message,
     String?phone,
     DateTime?dateTime,
     SignupEnum?signupEnum,
    String?countrycode
}){
    return SignupStates(
      username:  username??this.username,
      useremail: useremail??this.useremail,
      password: password??this.password,
      images: images??this.images,
      message: message??this.message,
      phone: phone??this.phone,
      signupEnum: signupEnum??this.signupEnum,
      dateTime: dateTime??this.dateTime,
      countrycode: countrycode??this.countrycode
    );
  }

  @override
  List<Object>get props => [useremail,username,password,signupEnum,images,dateTime,countrycode,phone,message];
}