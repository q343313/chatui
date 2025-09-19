part of 'default_bloc.dart';



class DefaultStates extends Equatable{
  final bool showpassword;
  final bool oncheckbox;
  DefaultStates({
    this.oncheckbox = false,
    this.showpassword = true
});
  DefaultStates copyWith({bool?showpassword,bool?oncheckbox}){
    return DefaultStates(
      showpassword: showpassword??this.showpassword,
      oncheckbox: oncheckbox??this.oncheckbox
    );
  }
  @override
  List<Object>get props => [showpassword,oncheckbox];
}
