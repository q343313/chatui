import 'package:chat/allpaths.dart';
import 'package:chat/bloc/updatedbloc/profile_bloc.dart';
import 'package:chat/getx/profilecontroller.dart';
import 'package:chat/views/navigationscreens/profilescreens/editprofilescreens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/http.dart';
import 'package:get/get_core/src/get_main.dart';

class Profilescreens extends StatefulWidget {
  const Profilescreens({super.key});

  @override
  State<Profilescreens> createState() => _ProfilescreensState();
}

class _ProfilescreensState extends State<Profilescreens> {
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    profileController.getprofildata();
    print(profileController.username.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Profile Screen"),
      ),
      body: Center(
        child: Column(
          children: [
            FutureBuilder(future: SharedPreferences.getInstance(),
                builder: (context,snapshpt){
              if(snapshpt.connectionState == ConnectionState.waiting){
                return CircularProgressIndicator(color: Colors.white,);
              }else{
                final data = snapshpt.data!;
                final username = data.getString("username").toString();
                final email = data.getString("email").toString();
                final phone = data.getString("phone").toString();
                final imageee  = data.getString("image").toString();
                return Column(
                  children: [
                    SizedBox(height: 30,),
                    BlocListener<ImageBloc, ImagesStates>(
                      listener: (context, state) {
                        if(state.imagepath!.path.isNotEmpty&& state.imagepath != null){
                          context.read<ProfileBloc>().add(AddUpdatedImages(image: state.imagepath!.path.toString()));
                          // profileController.getprofildata();
                        }
                      },
                      child: BlocBuilder<ImageBloc, ImagesStates>(
                          builder: (context, state) {
                            final image = state.imagepath;
                            return InkWell(
                              onTap: ()=>showimagedialog(context),
                              child: image != null && image.path.isNotEmpty
                                  ?Customimagewidget(image: image.path.toString(),radius: 80,)
                                  : Customimagewidget(image:imageee,radius: 80,),
                            );
                          }),
                    ),
                    SizedBox(height: 6,),
                    AutoSizeText(username,style: Theme.of(context).textTheme.bodyLarge,),
                    AutoSizeText(email,style:TextStyle(color: AppColors.containerlightmode,fontSize: 14,fontFamily: "semibold")),
                    AutoSizeText(phone,style:TextStyle(color: AppColors.containerlightmode,fontSize: 14,fontFamily: "semibold")),
                    SizedBox(height: 20,),
                    CustomCardButton()
                  ],
                );
              }
                })
          ],
        ),
      ),
    );
  }
}


class CustomCardButton extends StatelessWidget {
  const CustomCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        customcardbutton(context: context, icon: Icon(Icons.logout,color: Colors.white,), name: "logout",
            callback: (){
              showlogoutdialog(callback: (){
                Navigator.pop(context);
                context.read<SignupBloc>().add(LogoutUserAccount());
                Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
              },
                content: "Are you agree to logout your account if you logout your account you can create new account",
              title: "Logout",
                context: context
              );
            }),
        customcardbutton(context: context, icon: Icon(Icons.delete,color: Colors.red,), name: "delete",
            callback: (){
              showlogoutdialog(callback: (){
                Navigator.pop(context);
                context.read<SignupBloc>().add(LogoutUserAccount());
                Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
              },
                  content: "Are you agree to Delete your account if you Delete your account you can create new account",
                  title: "Delete",
                  context: context
              );
            }),
        customcardbutton(context: context, icon: Icon(Icons.edit,color: Colors.blue,), name: "edit",
            callback: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Editprofilescreens()));
            }),
      ],
    );
  }
}


Future<void>showlogoutdialog({required BuildContext context,required String title,required String content,required VoidCallback callback}){
  return showDialog(context: context,
      builder: (context)=>AlertDialog(
        backgroundColor: AppColors.cardlightmode,
        title: Text(title,style: Theme.of(context).textTheme.bodyLarge,),
        content: Text(content,style: Theme.of(context).textTheme.bodySmall,),
        actions: [
          TextButton(onPressed: (){Navigator.pop(context);}, child: Text("cancel",style: TextStyle(color: AppColors.containerlightmode,fontFamily: "bold"),)),
          TextButton(onPressed:callback, child: Text(title,style: TextStyle(color: AppColors.containerlightmode,fontFamily: "bold"),))
        ],
      ));
}

Widget customcardbutton({required BuildContext context,required Icon icon,required String name,required VoidCallback callback}){
  return InkWell(
    onTap: callback,
    child: Card(
    color: AppColors.cardlightmode,
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Center(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          Text(name,style: Theme.of(context).textTheme.bodySmall,)
      ],
        ),
        ),
    ),
        ),
  );
    }