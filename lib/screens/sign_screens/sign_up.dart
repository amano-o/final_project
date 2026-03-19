import 'package:final_project/extensions_valid/extensions.dart';
import 'package:final_project/screens/bottomnavbar/mainpage.dart';
import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailcont = TextEditingController();
  TextEditingController passcont = TextEditingController();
  GlobalKey<FormState> _registkey = GlobalKey<FormState>();
  bool isVisibile = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 25, right: 25),
        child: Form(
          key: _registkey,
          child: Column(
            spacing: 15,

            crossAxisAlignment: .start,
            children: [
              signUp(),

              create(),

              namedLabel(),
              nameFeild(),

              emaillabel(),
              emailField(),

              passLabel(),
              passFeild(),

              registbutton(context),
              toSignIn(context),

              Spacer(),
              terms(),
            ],
          ),
        ),
      ),
    );
  }

  Align terms() {
    return Align(
      alignment: .bottomCenter,
      child: Column(
        children: [
          Text(
            ' By Clicking Register, you agree to our',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
              fontWeight: .bold,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Terms and Data Policy',
              style: TextStyle(fontWeight: .bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Row toSignIn(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Text(
          ' Have an account?',
          style: TextStyle(
            color: Colors.grey[500],
            fontSize: 16,
            fontWeight: .bold,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignIn()),
            );
          },

          child: Text(
            'Sign In',
            style: TextStyle(fontWeight: .bold, fontSize: 16),
          ),
        ),
      ],
    );
  }

  MaterialButton registbutton(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        if (_registkey.currentState!.validate()) {
          Navigator.of(context).pop();
        }
        ;
      },
      minWidth: double.infinity,
      height: 60,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(48)),

      color: Color(0xff54408C),
      child: Text(
        'Register',
        style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 20),
      ),
    );
  }

  TextFormField passFeild() {
    return TextFormField(
      controller: passcont,
      validator: (val) =>
          val!.isValidPassword() ? null : 'Please, enter valid password',

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: .none,
        ),
        fillColor: Colors.grey[50],
        filled: true,
        hint: Text(
          'Your password',
          style: TextStyle(color: Colors.grey[400], fontSize: 17),
        ),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {});

            isVisibile = !isVisibile;
          },
          icon: Icon(
            isVisibile
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.grey[500],
          ),
        ),
      ),
      obscureText: isVisibile,
    );
  }

  Text passLabel() {
    return Text(
      'Password ',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 15),
    );
  }

  TextFormField emailField() {
    return TextFormField(
      controller: emailcont,
      validator: (value) =>
          value!.isValidEmail() ? null : 'Please, enter valid email',

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: .none,
        ),
        fillColor: Colors.grey[50],
        filled: true,
        hint: Text(
          'Your email',
          style: TextStyle(color: Colors.grey[400], fontSize: 17),
        ),
      ),
    );
  }

  Text emaillabel() {
    return Text(
      'Email ',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 15),
    );
  }

  TextFormField nameFeild() {
    return TextFormField(
      validator: (value) =>
          value!.length > 3 ? 'null' : 'Please , Enter valid name',
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: .none,
        ),
        fillColor: Colors.grey[50],
        filled: true,
        hint: Text(
          'Your name',
          style: TextStyle(color: Colors.grey[400], fontSize: 17),
        ),
      ),
    );
  }

  Text namedLabel() {
    return Text(
      'Name ',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 15),
    );
  }

  Text create() {
    return Text(
      'Create account and choose favourite menu',
      style: TextStyle(color: Colors.grey[500], fontSize: 16),
    );
  }

  Text signUp() {
    return Text(
      'Sign Up',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 30),
    );
  }
}
