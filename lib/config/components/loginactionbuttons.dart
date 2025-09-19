
import '../../allpaths.dart';

class LoginActionButton extends StatelessWidget {
  const LoginActionButton({
    super.key,
    required this.controller,
    required this.emailcontroller,
    required this.passwordcontroller,
    required this.formkey
  });

  final TextEditingController emailcontroller;
  final TextEditingController passwordcontroller;
  final AnimationController controller;
  final GlobalKey<FormState>formkey;

  @override
  Widget build(BuildContext context) {
    final fontsize = MediaQuery.of(context).size.width * 0.025;
    return BlocListener<LoginBloc, LoginStates>(
      listener: (context, state) {
        if(state.loginEnum == LoginEnum.success){
          context.read<LoginBloc>().add(ResetLoginStates());
          context.read<ImageBloc>().add(DeleteImage());
          context.read<DefaultBloc>().add(ResetDefaultStates());
          CustomSnackbarwidget.flushbarwidget(context: context, title: "Login succesfully", message: state.message.toString());
          Navigator.pushReplacementNamed(context, RouteNames.homescreen);
          emailcontroller.clear();
          passwordcontroller.clear();
          print("User Account Creted Succesfully");

        }else if(state.loginEnum == LoginEnum.notexists){
          context.read<LoginBloc>().add(ResetLoginStates());
          context.read<ImageBloc>().add(DeleteImage());
          context.read<DefaultBloc>().add(ResetDefaultStates());
          CustomSnackbarwidget.flushbarwidget(context: context, title: "Not Exists", message: state.message.toString());
          Navigator.pushReplacementNamed(context, RouteNames.signupscreen);
          emailcontroller.clear();
          passwordcontroller.clear();
        }else if(state.loginEnum == LoginEnum.failure){
          context.read<LoginBloc>().add(ResetLoginStates());
          context.read<ImageBloc>().add(DeleteImage());
          context.read<DefaultBloc>().add(ResetDefaultStates());
          CustomSnackbarwidget.flushbarwidget(context: context, title: "Login Failed", message: state.message.toString());
          emailcontroller.clear();
          passwordcontroller.clear();

        }
      },
      child: BlocBuilder<LoginBloc, LoginStates>(
        builder: (context, state) {
          return SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: (){
              if(formkey.currentState!.validate()){
                context.read<LoginBloc>().add(LoginUserAccount());
              }
            },
                child:BlocBuilder<LoginBloc,LoginStates>(builder: (context,state){
                  switch(state.loginEnum){
                    case LoginEnum.loading:
                      return SpinKitFadingCircle(
                        controller: controller,
                        color: Colors.white,
                      );
                    case LoginEnum.notexists:
                    case LoginEnum.success:
                    case LoginEnum.failure:
                    case LoginEnum.initial:
                      return AutoSizeText("Login",minFontSize: 20,maxFontSize: 25,style: Theme.of(context).textTheme.bodyLarge,);
                  }
                }) ),
          );
        },
      ),
    );
  }
}