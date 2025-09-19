

import '../../allpaths.dart';

class SignUpActionButton extends StatelessWidget {
  const SignUpActionButton({
    super.key,
    required this.controller,
    required this.formkey,
    required this.phonecontroller,
    required this.passwordcontroller,
    required this.emailcontroller,
    required this.usernamecontroller,
  });
  final GlobalKey<FormState>formkey;
  final AnimationController controller;
  final TextEditingController emailcontroller;
  final TextEditingController passwordcontroller;
  final TextEditingController usernamecontroller;
  final TextEditingController phonecontroller;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupBloc, SignupStates>(
        listener: (context, state) {
          if(state.signupEnum == SignupEnum.success){
            context.read<SignupBloc>().add(ResetSignupStates());
            context.read<ImageBloc>().add(DeleteImage());
            context.read<DefaultBloc>().add(ResetDefaultStates());
            CustomSnackbarwidget.flushbarwidget(context: context, title: "Signup succesfully", message: "${state.message}Please sign in your ACCOUNT");
            Navigator.pushReplacementNamed(context, RouteNames.homescreen);
            emailcontroller.clear();
            passwordcontroller.clear();
            usernamecontroller.clear();
            phonecontroller.clear();
            print("User Account Creted Succesfully");

          }else if(state.signupEnum == SignupEnum.failure){
            context.read<SignupBloc>().add(ResetSignupStates());
            context.read<ImageBloc>().add(DeleteImage());
            context.read<DefaultBloc>().add(ResetDefaultStates());
            CustomSnackbarwidget.flushbarwidget(context: context, title: "Signup Failed", message: state.message.toString(),color: Colors.red);
            emailcontroller.clear();
            passwordcontroller.clear();
            usernamecontroller.clear();
            phonecontroller.clear();

          }else if(state.signupEnum == SignupEnum.exists){
            context.read<SignupBloc>().add(ResetSignupStates());
            context.read<ImageBloc>().add(DeleteImage());
            context.read<DefaultBloc>().add(ResetDefaultStates());
            Navigator.pushNamed(context, RouteNames.loginscreen);
            CustomSnackbarwidget.flushbarwidget(context: context, title: "Email exists", message: state.message.toString());
            emailcontroller.clear();
            passwordcontroller.clear();
            usernamecontroller.clear();
            phonecontroller.clear();
          }
        },
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
              onPressed: (){
                if(formkey.currentState!.validate()){
                  final defaultstate = context.read<DefaultBloc>().state;
                  if(defaultstate.oncheckbox == false){
                    CustomSnackbarwidget.flushbarwidget(context: context, title: "Check Boc Fill", message: "Please fill the check box",color: Colors.orange);
                  }else{
                    context.read<SignupBloc>().add(SignupUserAccount());
                  }

                }
              },
              child:BlocBuilder<SignupBloc,SignupStates>(
                  builder: (context,state){
                    switch(state.signupEnum){
                      case SignupEnum.loading:
                        return SpinKitFadingCircle(
                          controller: controller,
                          color: Colors.white,
                        );
                      case SignupEnum.exists:
                      case SignupEnum.success:
                      case SignupEnum.failure:
                      case SignupEnum.initial:
                      case SignupEnum.profile:
                        return  AutoSizeText("Signup",style: Theme.of(context).textTheme.bodyLarge,);
                    }
                  })),
        ));
  }
}
