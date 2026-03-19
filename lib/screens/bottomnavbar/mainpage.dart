import 'package:final_project/screens/bottomnavbar/cart.dart';
import 'package:final_project/screens/bottomnavbar/category.dart';
import 'package:final_project/screens/bottomnavbar/home.dart';
import 'package:final_project/screens/bottomnavbar/notifcations.dart';
import 'package:final_project/screens/bottomnavbar/profile.dart';
import 'package:flutter/material.dart';

class Pages extends StatefulWidget {
  const Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  int index = 0;

  final List<Widget> page = [HomeScreen(), Category(), Cart(), Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.search),
        title: Text(
          titles[index],
          style: TextStyle(fontWeight: .bold, fontSize: 25),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Notifications()),
              );
            },
            icon: Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: page[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) {
          setState(() {
            this.index = value;
          });
        },

        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.my_library_books_outlined),
            label: 'Category',
          ),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

List<String> titles = ['Home', 'Category', 'My Cart', 'Profile'];
