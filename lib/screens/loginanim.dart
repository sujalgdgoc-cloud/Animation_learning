import 'package:animexample/screens/list_anim.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login>with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> loginFadeIn;
  late Animation<Offset> slidIn;
  late Animation<double> Scale;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1500));
    loginFadeIn= Tween<double>(begin: 0, end: 1).animate(controller);
    slidIn = Tween<Offset>(begin: Offset(0, 1), end: Offset.zero).animate(CurvedAnimation(parent: controller, curve: Curves.ease));
    Scale = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: controller, curve: Curves.ease));
    controller.forward();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
        Center(
          child: FadeTransition(
            opacity: loginFadeIn,
            child: FlutterLogo(
            size: 150,
            ),
          ),
        ),
          SlideTransition(
            position: slidIn,
            child: ScaleTransition(
              scale: Scale,
              child: Container(
                margin: EdgeInsets.all(20),
                height: MediaQuery.of(context).size.height * 0.5,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "Email"
                      ),
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                          labelText: "Password"
                      ),
                    ),
                    ElevatedButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ListAnim()));
                    }, child: Text("Next page"))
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
