
import 'package:bloc/bloc.dart';
import 'package:chat/repository/imagesrepository/imagerepository.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

part 'imagebloc_event.dart';
part 'imagebloc_state.dart';


class ImageBloc extends Bloc<ImagesEvent,ImagesStates>{
  final ImageRepository imageRepository;
  ImageBloc(this.imageRepository):super(ImagesStates()){
    on<CameraCapture>(cameraimage);
    on<GalleryCapture>(galleyimage);
    on<DeleteImage>(delete_images);
  }

  cameraimage(CameraCapture event,Emitter<ImagesStates>emit)async{
    final image =await imageRepository.cameraimage();
    emit(state.copyWith(imagepath: image));
  }

  galleyimage(GalleryCapture event,Emitter<ImagesStates>emit)async{
    final image = await imageRepository.galleraimage();
    emit(state.copyWith(imagepath: image));
  }

  delete_images(DeleteImage event,Emitter<ImagesStates>emit){
    emit(state.copyWith(imagepath:  null));
  }
}


