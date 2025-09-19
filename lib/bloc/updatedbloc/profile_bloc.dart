import 'package:bloc/bloc.dart';
import 'package:chat/allpaths.dart';
import 'package:meta/meta.dart';

part 'profile_event.dart';
part 'profile_state.dart';


class ProfileBloc extends Bloc<ProfileEvent,ProfileStates>{
  ProfileBloc():super(ProfileStates()){
    on<AddUpdatedPhoneNumber>(_addphone);
    on<AddUpdatedusername>(_addupdatedusername);
    on<AddUpdatedImages>(_addupdatedimage);
    on<UpdatedProfile>(_updated);
    on<ResetUpdatedStates>(_reset_status);
    on<AddUpdatedCountryCode>(_addcountrycode);
  }

  _addupdatedimage(AddUpdatedImages event,Emitter<ProfileStates>emit)async{

    var peref = await SharedPreferences.getInstance();
    final firstimage =peref.getString("image").toString();
    final newimage = event.image == null || event.image.isEmpty?firstimage:event.image;
    peref.setString("image", newimage);
    emit(state.copyWith(image: event.image));
  }

  _addupdatedusername(AddUpdatedusername event,Emitter<ProfileStates>emit){
    emit(state.copyWith(username: event.username));
  }

  _addphone(AddUpdatedPhoneNumber event,Emitter<ProfileStates>emit){
    emit(state.copyWith(phonenumber: event.phonenumber));
  }

  _addcountrycode(AddUpdatedCountryCode event,Emitter<ProfileStates>emit){
    emit(state.copyWith(counrtcode: event.countrycode));
  }

  _updated(UpdatedProfile event,Emitter<ProfileStates>emit)async{
    var peref = await SharedPreferences.getInstance();
    final firstimage =peref.getString("image").toString();
    final username = peref.getString("username").toString();
    final phonenumber = peref.getString("phone").toString();
    final countrycode2 = phonenumber.characters.take(5);
    String updatename  = state.username == null || state.username.isEmpty?username:state.username;
    String updatedphone =state.phonenumber == null || state.phonenumber.isEmpty?phonenumber: state.phonenumber;
    final newimage = state.image == null || state.image.isEmpty?firstimage:state.image;
    final newphonenumber = state.counrtcode == null ||state.counrtcode.isEmpty?countrycode2.toString()+updatedphone:state.counrtcode + updatedphone;
    peref.setString("image", newimage);
    peref.setString("username", updatename);
    peref.setString("phone", newphonenumber);
    emit(state.copyWith(message: "USer Profile updated succesfully"));
  }

  _reset_status(ResetUpdatedStates event,Emitter<ProfileStates>emit){
    emit(state.copyWith(username: "",image: "",phonenumber: ""));
  }
}
