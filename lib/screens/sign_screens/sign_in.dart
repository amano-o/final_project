import 'package:final_project/extensions_valid/extensions.dart';
import 'package:final_project/screens/bottomnavbar/mainpage.dart';
import 'package:final_project/screens/sign_screens/sign_up.dart';
import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController emailcont = TextEditingController();
  TextEditingController passcont = TextEditingController();
  GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool isVisibile = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.only(left: 25, top: 25, right: 25),
        child: Form(
          key: _formkey,
          child: SafeArea(
            child: Column(
              spacing: 15,

              crossAxisAlignment: .start,
              children: [
                welcome(),

                signText(),
                emailLabel(),
                emailChecking(),

                passLabel(),
                passChecking(),

                forgotpass(),

                loginbutton(context),

                toSignup(),

                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey[300],
                        height: 5,
                        endIndent: 5,
                        thickness: 1,
                      ),
                    ),
                    Text('Or With ', style: TextStyle(color: Colors.grey[500])),
                    Expanded(
                      child: Divider(
                        indent: 5,
                        color: Colors.grey[300],
                        thickness: 1,
                      ),
                    ),
                  ],
                ),

                signWgoogle(),
                signWapple(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  OutlinedButton signWapple() {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Color.fromARGB(255, 219, 219, 219)),
        fixedSize: Size(double.infinity, 50),
      ),

      child: Row(
        mainAxisAlignment: .center,
        children: [
          Icon(Icons.apple, color: Colors.black, size: 35),
          SizedBox(width: 15),
          Text(
            'Sign in with Apple',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
        ],
      ),
    );
  }

  OutlinedButton signWgoogle() {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Color.fromARGB(255, 219, 219, 219)),
        fixedSize: Size(double.infinity, 50),
      ),
      child: Row(
        mainAxisAlignment: .center,
        children: [
          CircleAvatar(
            child: Image.asset(
              'assets/image/google.png',
              width: 25,
              height: 25,
            ),
            backgroundColor: Color.fromARGB(0, 255, 255, 255),
          ),
          SizedBox(width: 15),
          Text(
            'Sign in with Google',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Row toSignup() {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Text(
          'Dont have an account?',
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
              MaterialPageRoute(builder: (context) => SignUp()),
            );
          },
          child: Text(
            'Sign Up',
            style: TextStyle(fontWeight: .bold, fontSize: 16),
          ),
        ),
      ],
    );
  }

  MaterialButton loginbutton(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        if (_formkey.currentState!.validate()) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Pages()),
          );
        }
        ;
      },
      minWidth: double.infinity,
      height: 60,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(48)),

      color: Color(0xff54408C),
      child: Text(
        'Login',
        style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 20),
      ),
    );
  }

  TextButton forgotpass() {
    return TextButton(
      onPressed: () {},
      child: Text(
        'Forgot Password ?',
        style: TextStyle(fontWeight: .bold, fontSize: 17),
      ),
    );
  }

  TextFormField passChecking() {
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
          'Your Password',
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

  TextFormField emailChecking() {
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
          'Your Email',
          style: TextStyle(color: Colors.grey[400], fontSize: 17),
        ),
      ),
    );
  }

  Text emailLabel() {
    return Text(
      'Email ',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 15),
    );
  }

  Text signText() {
    return Text(
      'Sign to your account',
      style: TextStyle(color: Colors.grey[500], fontSize: 18),
    );
  }

  Text welcome() {
    return Text(
      'Welcome Back 👋',
      style: TextStyle(fontWeight: .bold, color: Colors.black, fontSize: 30),
    );
  }
}
