import 'package:final_project/screens/bottomnavbar/mainpage.dart';
import 'package:final_project/screens/bottomnavbar/notifcations.dart';
import 'package:final_project/screens/onbording_screen/onbording.dart';
import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:final_project/screens/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:final_project/screens/sign_screens/sign_up.dart';
import 'package:animate_do/animate_do.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Logo());
  }
}
