import 'package:final_project/screens/sign_screens/sign_in.dart';
import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 20,
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  child: Icon(Icons.face_4_rounded, size: 50),
                  radius: 30,
                ),
                SizedBox(width: 15),
                Column(
                  spacing: 2,
                  mainAxisAlignment: .start,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Amano Ahmed',
                      style: TextStyle(fontWeight: .bold, fontSize: 20),
                    ),

                    Text(
                      '(+20)21254485',
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    ),
                  ],
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SignIn()),
                    );
                  },
                  child: Text(
                    'Logout',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: .bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),

            ListTile(
              leading: Icon(Icons.person, color: Color(0xff54408C), size: 30),
              title: Text(
                'My Account',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
            ListTile(
              leading: Icon(Icons.place, color: Color(0xff54408C), size: 30),
              title: Text(
                'Address',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
            ListTile(
              leading: Icon(Icons.percent, color: Color(0xff54408C), size: 30),
              title: Text(
                'offers & promos',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
            ListTile(
              leading: Icon(Icons.favorite, color: Color(0xff54408C), size: 30),
              title: Text(
                'your favourites',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
            ListTile(
              leading: Icon(
                Icons.library_books,
                color: Color(0xff54408C),
                size: 30,
              ),
              title: Text(
                'order history',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
            ListTile(
              leading: Icon(
                Icons.message_outlined,
                color: Color(0xff54408C),
                size: 30,
              ),
              title: Text(
                'help center',
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),

              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
