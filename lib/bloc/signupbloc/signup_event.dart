part of 'signup_bloc.dart';

abstract class SignupEvent extends Equatable{
  @override
  List<Object>get props => [];
}



class ChangeEmail extends SignupEvent{
  final String email;
  ChangeEmail({required this.email});
  @override
  List<Object>get props => [email];
}

class ChangePassword extends SignupEvent{
  final String password;
  ChangePassword({required this.password});
  @override
  List<Object>get props => [password];
}

class ChangePhoneNumber extends SignupEvent{
  final String phone;
  ChangePhoneNumber({required this.phone});
  @override
  List<Object>get props => [phone];
}

class ChangeUserName extends SignupEvent{
  final String username;
  ChangeUserName({required this.username});
  @override
  List<Object>get props => [username];
}

class ChangeUserDateofBirth extends SignupEvent{
  final DateTime dateTime;
  ChangeUserDateofBirth({required this.dateTime});
  @override
  List<Object>get props => [dateTime];
}

class AddCountryCode extends SignupEvent{
  final String countrycode;
  AddCountryCode({required this.countrycode});
  @override
  List<Object>get props => [countrycode];
}

class AddUserImage extends SignupEvent{
  final String images;
  AddUserImage({required this.images});
  @override
  List<Object>get props => [images];
}

class SignupUserAccount extends SignupEvent{}
class ResetSignupStates extends SignupEvent{}

class LogoutUserAccount extends SignupEvent{}

