


import 'package:image_picker/image_picker.dart';

class ImageRepository{

  final _picked = ImagePicker();

  Future<XFile?>cameraimage()async{
    XFile?imagepath  = await _picked.pickImage(source: ImageSource.camera,imageQuality: 90);
    return imagepath;
  }

  Future<XFile?>galleraimage()async{
    XFile?imagepath = await _picked.pickImage(source: ImageSource.gallery,imageQuality: 90);
    return imagepath;
  }

}