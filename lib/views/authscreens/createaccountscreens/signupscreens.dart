
import '../../../allpaths.dart';

class Signupscreens extends StatefulWidget {
  const Signupscreens({super.key});
  @override
  State<Signupscreens> createState() => _SignupscreensState();
}
class _SignupscreensState extends State<Signupscreens> with TickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal:width * 0.04),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                cardwidget(
                  context, "CREATE ACCOUNT", SignupCustomWidget())
              ],
            ),
          ),
        ),
      ),
    );
  }
}









