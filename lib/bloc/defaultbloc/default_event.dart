part of 'default_bloc.dart';



abstract class DefaultEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class ShowPassword extends DefaultEvent{}
class ShowCheckBox extends DefaultEvent{}
class ResetDefaultStates extends DefaultEvent{}