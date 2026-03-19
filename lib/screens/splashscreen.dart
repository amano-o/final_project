import 'package:final_project/screens/bottomnavbar/mainpage.dart';
import 'package:final_project/screens/onbording_screen/onbording.dart';
import 'package:final_project/screens/onbording_screen/onbordingmodels.dart';
import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class Logo extends StatefulWidget {
  const Logo({super.key});

  @override
  State<Logo> createState() => _LogoState();
}

class _LogoState extends State<Logo> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Onbording()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54408C),
      body: Center(
        child: FadeInDown(child: Image.asset('assets/image/bazarlogo.png')),
      ),
    );
  }
}
