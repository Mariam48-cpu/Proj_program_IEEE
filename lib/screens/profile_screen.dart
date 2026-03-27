import 'package:flutter/material.dart';
import 'package:session8_program/Model/profile_dataModel.dart';
import 'package:session8_program/widgets/profile_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<ProfileDatamodel> list = [
      ProfileDatamodel(
        leading: "assets/profile.png",
        title: "John Doe",
        subTitle: "(+1) 234 567 890",
        trailing: "Logout",
        color: Color(0xffEF5A56),
      ),
      ProfileDatamodel(
        leading: Icons.person,
        title: "My Account",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
      ProfileDatamodel(
        leading: Icons.location_on,
        title: "Address",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
      ProfileDatamodel(
        leading: Icons.local_offer,
        title: "Offers & Promos",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
      ProfileDatamodel(
        leading: Icons.favorite,
        title: "Your Favorites",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
      ProfileDatamodel(
        leading: Icons.receipt_long,
        title: "Order History",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
      ProfileDatamodel(
        leading: Icons.chat,
        title: "Help Center",
        subTitle: "",
        trailing: ">",
        color: Colors.grey,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.separated(
        itemCount: list.length,
        separatorBuilder: (context, index) {
          if (index == 0) {
            return Divider(thickness: 1, height: 1);
          } else {
            return SizedBox();        
          }
        },
        itemBuilder: (context, index) {
          return Column(
            children: [
              SizedBox(height: 10),
              if (index == 0) Divider(thickness: 1, height: 1),
              ProfileWidget(profile: list[index], first: index == 0),
            ],
          );
        },
      ),
    );
  }
}
