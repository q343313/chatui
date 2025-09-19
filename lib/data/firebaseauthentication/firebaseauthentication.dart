

import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthentication{

  signupuser(String email,String password)async{
    UserCredential credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  }
  loginuseraccount(String email,String password)async{
    await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
  }

  logoutuser()async{
    await FirebaseAuth.instance.signOut();
  }

  resetpassword(String email)async{
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

}