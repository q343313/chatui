part of 'reset_bloc.dart';


abstract class ResetEvent extends Equatable{
  @override
  List<Object>get props => [];
}


class AddResetEmail extends ResetEvent{
  final String email;
  AddResetEmail({required this.email});
  @override
  List<Object>get props => [email];
}

class ResetEmailSend extends ResetEvent{}
class ResetResetStates extends ResetEvent{}