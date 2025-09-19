
import '../../allpaths.dart';

class LoginCustomWidget extends StatefulWidget {
  const LoginCustomWidget({super.key});

  @override
  State<LoginCustomWidget> createState() => _LoginCustomWidgetState();
}
class _LoginCustomWidgetState extends State<LoginCustomWidget> with TickerProviderStateMixin{
  late AnimationController controller;
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller  = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  late LoginBloc loginBloc;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loginBloc = LoginBloc(getIt());
    controller  =AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>loginBloc,
      child: Form(
        key: _formkey,
        child: Column(
          children: [
            SizedBox(height: 20,),
            BlocBuilder<LoginBloc, LoginStates>(
              builder: (context, state) {
                return CustomTextFieldWidget(
                  label: "email",
                  hint: "******@***gmail.com",
                  controller: emailcontroller,
                  validator: (value)=>AppVallidation.emailvalidation(value.toString()),
                  func: (value)=>context.read<LoginBloc>().add(AddUserEmail(email: value)),
                  preffixicon: Icon(Icons.email),
                );
              },
            ),
            SizedBox(height: 13,),
            BlocBuilder<DefaultBloc, DefaultStates>(
              buildWhen: (privies,current)=>privies.showpassword != current.showpassword,
              builder: (context, state) {
                return BlocBuilder<LoginBloc, LoginStates>(
                  builder: (context, states) {
                    return CustomTextFieldWidget(
                      label: "password",
                      validator: (value)=>AppVallidation.passwordvallidation(value.toString()),
                      onstracttext: state.showpassword,
                      controller: passwordcontroller,
                      func: (value)=>context.read<LoginBloc>().add(AddUserPassword(password: value)),
                      hint: "******",
                      suffixicon: IconButton(onPressed: (){
                        context.read<DefaultBloc>().add(ShowPassword());
                      }, icon: Icon(state.showpassword?Icons.visibility:Icons.visibility_off)),
                      preffixicon: Icon(Icons.lock),
                    );
                  },
                );
              },
            ),
            forgetpasswordbutton(context),
            SizedBox(height: 40,),
            LoginActionButton(emailcontroller: emailcontroller,passwordcontroller: passwordcontroller,controller: controller,formkey:_formkey ,),
            SizedBox(height: 20,),
            CustomAuthButton(text: "Don't have account?", buttoname: "Signup", callback: (){
              Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
            })
          ],
        ),
      ),
    );
  }
}



Widget forgetpasswordbutton(BuildContext context){
  return Align(
      alignment: Alignment.topRight,
      child:TextButton(onPressed: (){
        Navigator.pushNamed(context, RouteNames.resetpassword);
      }, child:  AutoSizeText("Forget password?",maxFontSize: 23,minFontSize: 18,style: TextStyle(
          color: AppColors.containerlightmode,
          fontSize: 18,fontFamily: "bold"
      )),)
  );
}