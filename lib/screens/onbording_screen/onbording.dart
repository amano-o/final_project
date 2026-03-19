import 'package:dots_indicator/dots_indicator.dart';
import 'package:final_project/screens/onbording_screen/onbordingmodels.dart';
import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences_android/shared_preferences_android.dart';

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  int currentIndex = 0;
  PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 100, left: 20, right: 20),
          child: Column(
            spacing: 20,
            children: [
              Align(
                alignment: .topLeft,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => SignIn()),
                    );
                  },
                  child: Text(
                    'Skip',
                    style: TextStyle(color: Color(0xff54408C)),
                  ),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 300,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: onbording.length,
                  onPageChanged: (value) {
                    setState(() {
                      currentIndex = value;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = onbording[index];
                    return Image.asset(item.image);
                  },
                ),
              ),
              new DotsIndicator(
                dotsCount: onbording.length,
                position: currentIndex.toDouble(),
                decorator: DotsDecorator(
                  size: const Size.square(9.0),
                  activeSize: const Size(18.0, 9.0),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
              Text(
                onbording[currentIndex].title,
                style: TextStyle(fontWeight: .bold, fontSize: 20),
                textAlign: .center,
              ),
              Text(
                onbording[currentIndex].description,
                style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                textAlign: .center,
              ),

              MaterialButton(
                onPressed: () {
                  _controller.nextPage(
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeIn,
                  );
                  if (currentIndex == 2) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignIn()),
                    );
                  }
                  ;
                },
                minWidth: double.infinity,
                height: 60,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(48),
                ),

                color: Color(0xff54408C),
                child: Text(
                  currentIndex == 2 ? 'Get Started' : 'Next',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: .bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
