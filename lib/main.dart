import 'package:chat/allpaths.dart';
import 'package:chat/bloc/defaultbloc/default_bloc.dart';
import 'package:chat/bloc/imagebloc/imagebloc_bloc.dart';
import 'package:chat/bloc/signupbloc/signup_bloc.dart';
import 'package:chat/bloc/themebloc/themecubits.dart';
import 'package:chat/bloc/themebloc/themestates.dart';
import 'package:chat/bloc/updatedbloc/profile_bloc.dart';
import 'package:chat/config/domains/appthemes.dart';
import 'package:chat/config/route/route.dart';
import 'package:chat/config/route/routenames.dart';
import 'package:chat/data/firebaseauthentication/firebaseauthentication.dart';
import 'package:chat/data/notificationdata/notificationservecies.dart';
import 'package:chat/repository/imagesrepository/imagerepository.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_it/get_it.dart';
import 'data/firebasedata/notificationdatasave.dart';
import 'firebase_options.dart';

GetIt getIt = GetIt.instance;
void main() async {
  injection();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
 await NotificationServer().setbackgroundmessage();
 FirebaseMessaging.onMessageOpenedApp.listen((message){
   NotificationServer().handlenotification(message.data);
 });
 FirebaseMessaging.onBackgroundMessage(backgroundmessage);
  runApp(MyApp());
}

Future<void>backgroundmessage(RemoteMessage message)async{
  NotificationServer().handlenotification(message.data);
  NotificationSavedata().addnotificationinfirebase(message);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeCubit()),
          BlocProvider(create: (_)=>ImageBloc(getIt())),
          BlocProvider(create: (_)=>SignupBloc(getIt())),
          BlocProvider(create: (_)=>DefaultBloc()),
          BlocProvider(create: (_)=>ProfileBloc())
        ],
        child: BlocBuilder<ThemeCubit, ThemeStates>(
          builder: (context, state) {
            return GetMaterialApp(
              title: "Chat app",
              theme:state is LightThemeStates?AppThemes.lightthemedata:AppThemes.darkthemedata,
              initialRoute: RouteNames.splashscreen,
              locale: Locale("en","UK"),
              fallbackLocale: Locale("en","UK"),
              translations: Languages(),
              onGenerateRoute: Routes.ongenerateroute,
            );
          },
        ));
  }

}

void injection(){
  getIt.registerLazySingleton<ImageRepository>(()=>ImageRepository());
  getIt.registerLazySingleton<FirebaseAuthentication>(()=>FirebaseAuthentication());
}