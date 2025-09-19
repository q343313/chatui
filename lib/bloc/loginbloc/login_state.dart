part of 'login_bloc.dart';


class LoginStates extends Equatable{
  final String email;
  final String password;
  final String message;
  final LoginEnum loginEnum;

  LoginStates({
    this.password = "",
    this.loginEnum = LoginEnum.initial,
    this.email = "",
    this.message = ""
});
  LoginStates copyWith({
    String?email,
     String?password,
     String?message,
     LoginEnum?loginEnum
}){
    return LoginStates(
      email: email??this.email,
      password: password??this.password,
      message: message??this.message,
      loginEnum: loginEnum??this.loginEnum
    );
  }
  @override
  List<Object>get props => [email,password,loginEnum,message];
}