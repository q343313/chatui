import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'default_event.dart';
part 'default_state.dart';


class DefaultBloc extends Bloc<DefaultEvent,DefaultStates>{
  DefaultBloc():super(DefaultStates()){
    on<ShowCheckBox>(_oncheckbox);
    on<ShowPassword>(_onshowpassword);
    on<ResetDefaultStates>(_resetstates);
  }

  _onshowpassword(ShowPassword event,Emitter<DefaultStates>emit){
    emit(state.copyWith(showpassword: !state.showpassword));
  }
  _oncheckbox(ShowCheckBox event,Emitter<DefaultStates>emit){
    emit(state.copyWith(oncheckbox: !state.oncheckbox));
  }

  _resetstates(ResetDefaultStates event,Emitter<DefaultStates>emit){
    emit(state.copyWith(showpassword: false,oncheckbox: false));
  }
}
