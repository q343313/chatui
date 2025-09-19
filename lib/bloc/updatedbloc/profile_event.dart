part of 'profile_bloc.dart';



abstract class ProfileEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class AddUpdatedusername extends ProfileEvent{
  final String username;
  AddUpdatedusername({required this.username});
  @override
  List<Object>get props => [username];
}

class AddUpdatedImages extends ProfileEvent{
  final String image;
  AddUpdatedImages({required this.image});
  @override
  List<Object>get props => [image];
}

class AddUpdatedPhoneNumber extends ProfileEvent{
  final String phonenumber;
  AddUpdatedPhoneNumber({required this.phonenumber});
  @override
  List<Object>get props => [phonenumber];
}

class AddUpdatedCountryCode extends ProfileEvent{
  final String countrycode;
  AddUpdatedCountryCode({required this.countrycode});
  @override
  List<Object>get props => [countrycode];
}

class UpdatedProfile extends ProfileEvent{}
class ResetUpdatedStates extends ProfileEvent{}