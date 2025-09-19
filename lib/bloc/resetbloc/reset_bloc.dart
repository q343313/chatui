import 'package:bloc/bloc.dart';
import 'package:chat/allpaths.dart';
import 'package:meta/meta.dart';

part 'reset_event.dart';
part 'reset_state.dart';


class ResetBloc extends Bloc<ResetEvent,ResetStates>{
  final FirebaseAuthentication firebaseAuthentication;
  ResetBloc(this.firebaseAuthentication):super(ResetStates()){
    on<AddResetEmail>(_addresetemail);
    on<ResetEmailSend>(_resetsendemail);
    on<ResetResetStates>(_resetstates);
  }

  _addresetemail(AddResetEmail event,Emitter<ResetStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _resetsendemail(ResetEmailSend event,Emitter<ResetStates>emit)async{
    emit(state.copyWith(resetEnum: ResetEnum.loading));
    try {

      await firebaseAuthentication.resetpassword(state.email);
      emit(state.copyWith(resetEnum: ResetEnum.success,message: "Send email to reset password"));

    }on FirebaseAuthException catch(e){
      emit(state.copyWith(resetEnum: ResetEnum.failure,message: e.code.toString()));
    }
  }

  _resetstates(ResetResetStates event,Emitter<ResetStates>emit){
    emit(state.copyWith(email: "",resetEnum: ResetEnum.initial,message: ""));
  }
}
