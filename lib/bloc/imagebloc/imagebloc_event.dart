part of 'imagebloc_bloc.dart';



abstract class ImagesEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class CameraCapture extends ImagesEvent{}
class GalleryCapture extends ImagesEvent{}
class DeleteImage extends ImagesEvent{}
