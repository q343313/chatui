
import '../../allpaths.dart';

class Loginscreens extends StatefulWidget {
  const Loginscreens({super.key});
  @override
  State<Loginscreens> createState() => _LoginscreensState();
}
class _LoginscreensState extends State<Loginscreens> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: height *0.02),
        child: Center(
          child: SingleChildScrollView(
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [cardwidget(context, "LOGIN SCREEN", LoginCustomWidget())],),
          ),
        ),
      ),
    );
  }
}





