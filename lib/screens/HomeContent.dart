import 'package:flutter/material.dart';
import 'package:session8_program/Model/Menu_dataModel.dart';
import 'package:session8_program/screens/notification_screen.dart';
import 'package:session8_program/widgets/home_widgets/authors_list.dart';
import 'package:session8_program/widgets/home_widgets/products_list.dart';
import 'package:session8_program/widgets/home_widgets/slider_widget.dart';
import 'package:session8_program/widgets/home_widgets/title_section.dart';
import 'package:session8_program/widgets/home_widgets/vendors_list.dart';

class Homecontent extends StatefulWidget {
  const Homecontent({super.key});

  @override
  State<Homecontent> createState() => _HomecontentState();
}
class _HomecontentState extends State<Homecontent> {
  int currentIndex = 0;
  List<menuDataModel> menuData = [
    menuDataModel(
      title: "The Kite Runner",
      price: "\$20.99",
      image: "assets/menu1.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "\$14.99",
      image: "assets/menu2.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "\$20.99",
      image: "assets/menu3.jpeg",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "\$14.99",
      image: "assets/menu1.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "\$20.99",
      image: "assets/menu2.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "\$14.99",
      image: "assets/menu3.jpeg",
    ),
  ];

  List<menuDataModel> vendorsData = [
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor1.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor2.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor3.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor4.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor5.png",
    ),
    menuDataModel(
      title: "The Kite Runner",
      price: "14.99",
      image: "assets/vendor3.png",
    ),
  ];

  List<menuDataModel> authsData = [
    menuDataModel(
      title: "John Freeman",
      price: "Writer",
      image: "assets/auth1.png",
    ),
    menuDataModel(
      title: "Abraham verghese",
      price: "Writer",
      image: "assets/auth2.png",
    ),
    menuDataModel(
      title: "Richard Perston",
      price: "Novelist",
      image: "assets/auth3.png",
    ),
    menuDataModel(
      title: "John Freeman",
      price: "Writer",
      image: "assets/auth1.png",
    ),
    menuDataModel(
      title: "Abraham verghese",
      price: "Writer",
      image: "assets/auth2.png",
    ),
    menuDataModel(
      title: "Richard Perston",
      price: "Novelist",
      image: "assets/auth3.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: true,
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationScreen()),
              );
            },
            icon: Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),

      body: ListView(
        children: [
          Column(
            children: [
              SliderWidget(),
              SizedBox(height: 15),

              SectionTitle(title: "Top of Week"),
              ProductsList(list: menuData),

              SectionTitle(title: "Best Vendors"),
              VendorsList(list: vendorsData),

              SectionTitle(title: "Best Authors"),
              AuthorsList(list: authsData),

              SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}
