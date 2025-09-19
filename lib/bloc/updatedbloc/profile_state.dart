part of 'profile_bloc.dart';


class ProfileStates extends Equatable{
  final String username;
  final String phonenumber;
  final String image;
  final String message;
  final String counrtcode;

  ProfileStates({
    this.username = "",
    this.counrtcode = "",
    this.image = "",
    this.phonenumber = "",
    this.message  = ""
});

  ProfileStates copyWith({
    String?username,
     String?phonenumber,
    String?counrtcode,
     String?image,
    String?message
  }){
    return ProfileStates(
      username: username??this.username,
      phonenumber: phonenumber??this.phonenumber,
      image: image??this.image,
      counrtcode: counrtcode??this.counrtcode,
      message: message??this.message
    );
}
  @override
  List<Object>get props => [image,phonenumber,username,message,counrtcode];
}
