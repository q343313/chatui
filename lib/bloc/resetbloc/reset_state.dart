part of 'reset_bloc.dart';



class ResetStates extends Equatable{
  final String email;
  final ResetEnum resetEnum;
  final String message;
  ResetStates({this.resetEnum = ResetEnum.initial,this.email = "",this.message = ""});
  ResetStates copyWith({String?email,String?message,ResetEnum?resetEnum}){
    return ResetStates(
      message: message??this.message,
      email: email??this.email,
      resetEnum: resetEnum??this.resetEnum
    );
  }
  @override
  List<Object>get props => [email,message,resetEnum];
}
