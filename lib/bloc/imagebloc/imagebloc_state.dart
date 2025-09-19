part of 'imagebloc_bloc.dart';


class ImagesStates extends Equatable{
  final XFile?imagepath;
 const ImagesStates({this.imagepath});
  ImagesStates copyWith({XFile?imagepath}){
    return ImagesStates(
      imagepath: imagepath
    );
  }
  @override
  List<Object?>get props => [imagepath];
}
