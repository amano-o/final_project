import 'package:final_project/screens/bottomnavbar/home.dart';
import 'package:final_project/screens/onbording_screen/onbording.dart';
import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  final bool seen;

  MyApp({required this.seen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: seen ? SignIn() : Onbording());
  }
}
