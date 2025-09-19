
import '../../allpaths.dart';

class SignupCustomWidget extends StatefulWidget {
  SignupCustomWidget({super.key});

  @override
  State<SignupCustomWidget> createState() => _SignupCustomWidgetState();
}

class _SignupCustomWidgetState extends State<SignupCustomWidget>with TickerProviderStateMixin {
  late AnimationController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController phonecontroller =TextEditingController();

  final _formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Form(
      key: _formkey,
      child: Column(
        children: [

          SizedBox(height: 20,),
          BlocListener<ImageBloc, ImagesStates>(
            listener: (context, state) {
              if(state.imagepath != null && state.imagepath!.path.isNotEmpty){
                context.read<SignupBloc>().add(AddUserImage(images: state.imagepath!.path.toString()));
              }
            },
            child: BlocBuilder<ImageBloc, ImagesStates>(
              builder: (context, state) {
                final image =state.imagepath;
                return InkWell(
                    onTap: (){
                      showimagedialog(context);
                    },
                    child:image == null || image.path.isEmpty?
                    Customimagewidget()
                        :Customimagewidget(image: image.path.toString(),));
              },
            ),
          ),
          SizedBox(
            height: 400,
            child: SingleChildScrollView(
              child: Card(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.carddarkmode
                    : AppColors.cardlightmode,
                child: Column(
                  children: [
                    SizedBox(height: 20,),
                    CustomTextFieldWidget(
                      label: "username",
                      controller: usernamecontroller,
                      func: (value)=>context.read<SignupBloc>().add(ChangeUserName(username: value)),
                      hint: "Name",
                      validator: (value)=>AppVallidation.usernamevalidation(value.toString()),
                      preffixicon: Icon(Icons.account_circle),
                    ),
                    SizedBox(height: 13,),
                    CustomTextFieldWidget(
                      label: "email",
                      hint: "******@***gmail.com",
                      controller: emailcontroller,
                      validator: (value)=>AppVallidation.emailvalidation(value.toString()),
                      func: (value)=>context.read<SignupBloc>().add(ChangeEmail(email: value)),
                      preffixicon: Icon(Icons.email),
                    ),
                    SizedBox(height: 13,),
                    BlocBuilder<DefaultBloc, DefaultStates>(
                      buildWhen: (privies,current)=>privies.showpassword != current.showpassword,
                      builder: (context, state) {
                        return CustomTextFieldWidget(
                          label: "password",
                          validator: (value)=>AppVallidation.passwordvallidation(value.toString()),
                          onstracttext: state.showpassword,
                          controller: passwordcontroller,
                          func: (value)=>context.read<SignupBloc>().add(ChangePassword(password: value)),
                          hint: "******",
                          suffixicon: IconButton(onPressed: (){
                            context.read<DefaultBloc>().add(ShowPassword());
                          }, icon: Icon(state.showpassword?Icons.visibility:Icons.visibility_off)),
                          preffixicon: Icon(Icons.lock),
                        );
                      },
                    ),
                    SizedBox(height: 13,),
                    CustomPhonetextfield(phonecontroller: phonecontroller,),
                    SizedBox(height: 13,),
                    BlocBuilder<SignupBloc, SignupStates>(
                      builder: (context, state) {
                        return CustomTextFieldWidget(
                          label: "d-o-b",
                          hint: "${state.dateTime.day}-${state.dateTime.month}-${state.dateTime.year}",
                          onTap: ()async{
                            DateTime?datetime = await showDatePicker(
                                barrierColor: AppColors.cardlightmode,
                                context: context,
                                firstDate: DateTime(1980),
                                lastDate: DateTime(2012));
                            if(datetime != null){
                              context.read<SignupBloc>().add(ChangeUserDateofBirth(dateTime: datetime));
                            }
                          },
                          preffixicon: Icon(Icons.calendar_month),
                        );
                      },
                    ),
                    buildcheckbox(context),
                    SizedBox(height: 20,),
                    SignUpActionButton(
                      phonecontroller: phonecontroller,
                      controller: controller,
                      usernamecontroller: usernamecontroller,
                      formkey: _formkey,
                      passwordcontroller: passwordcontroller,
                      emailcontroller: emailcontroller,
                    ),
                    SizedBox(height: 10,),
                    CustomAuthButton(
                      callback: (){
                        Navigator.pushNamed(context, RouteNames.loginscreen);
                      },
                      text: "Already Have account?",buttoname: "Login",)
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}