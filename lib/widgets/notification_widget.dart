import 'package:flutter/material.dart';
import 'package:session8_program/Model/notification_dataModel.dart';
class NotificationWidget extends StatelessWidget {
  final int index;
   NotificationWidget({super.key, required this.index});
  List<notifiationDataModel> notificationList = [
    notifiationDataModel(
      title: "Carrie Fisher",
      body: "On the way",
      image: "assets/notificationImag/Image1.png",
      count: "1 items",
      colors: Color(0xff3784FB),
    ),
    notifiationDataModel(
      title: "The Da vinci Code",
      body: "Delivered",
      image: "assets/notificationImag/Image2.png",
      count: "1 items",
      colors: Color(0xff18A057),
    ),
    notifiationDataModel(
      title: "Carrie Fisher",
      body: "Delivered",
      image: "assets/notificationImag/Image3.png",
      count: "5 items",
      colors: Color(0xff18A057),
    ),
    notifiationDataModel(
      title: "The Waiting",
      body: "Cancelled",
      image: "assets/notificationImag/Image4.png",
      count: "2 items",
      colors: Color(0xffEF5A56),
    ),
  ];
  @override
  Widget build(BuildContext context) {
     final item = notificationList[index];
    return  ListTile(
          leading: ClipRRect(
           
            child: Image.asset(item.image),
          ),
          title: Text(item.title, style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Row(
            children: [
              Text(item.body, style: TextStyle(color: item.colors)),
              Text(" . "),
              Text(item.count),
            ],
          ),
        );
  }
}
