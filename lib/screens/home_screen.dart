import 'package:flutter/material.dart';
import 'package:session8_program/screens/profile_screen.dart';
import 'package:session8_program/screens/Category_screen.dart';
import 'package:session8_program/screens/HomeContent.dart';
import 'package:session8_program/screens/myCart_screen.dart';


class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> listItem = [
    Homecontent(),
    CategoryScreen(),
    myCartScreen(),
    ProfileScreen(),
  ];

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xff54408C),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: listItem[selectedIndex],
    );
  }
}
