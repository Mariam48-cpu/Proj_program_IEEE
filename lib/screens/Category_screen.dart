import 'package:flutter/material.dart';
import 'package:session8_program/screens/notification_screen.dart';
import 'package:session8_program/widgets/categort_widget.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        key: scaffoldKey,
        appBar: AppBar(
          elevation: 0,
          shadowColor: Colors.transparent,
          title: Text(
            "Category",
            style: TextStyle(
              color: Color(0xff121212),
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,

          automaticallyImplyLeading: false,

          leading: Icon(Icons.search, color: Color(0xff121212), size: 30),

          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NotificationScreen()),
                );
              },
              icon: Icon(
                Icons.notifications_none_outlined,
                color: Color(0xff121212),
                size: 30,
              ),
            ),
            SizedBox(width: 16),
          ],
          bottom: TabBar(
            padding: EdgeInsetsDirectional.only(start: -40),
            dividerColor: Colors.transparent,
            isScrollable: true,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            unselectedLabelStyle: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
            labelColor: Color(0xff121212),
            unselectedLabelColor: Color(0xffA6A6A6),
            indicatorColor: Color(0xff54408C),
            tabs: [
              Tab(text: "All"),
              Tab(text: "Novels"),
              Tab(text: "Self Love"),
              Tab(text: "Science"),
              Tab(text: "Romantic"),
            ],
          ),
        ),

        body: TabBarView(
          children: List.generate(5, (index) => CategortWidget(index: index)),
        ),
      ),
    );
  }
}
