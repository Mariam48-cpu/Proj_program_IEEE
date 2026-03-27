import 'package:flutter/material.dart';
// import 'package:session8_program/Model/notification_dataModel.dart';
import 'package:session8_program/widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Notification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Current", style: TextStyle(fontSize: 20, fontWeight: .bold)),
            SizedBox(height: 20,),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: .infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: NotificationWidget(index: 0),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text(
              "October 2021",
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              height: 260,
              width: .infinity,
              child: Column(
                children: [
                  NotificationWidget(index: 1),
                  Divider(),
                  NotificationWidget(index: 2),
                  Divider(),
                  NotificationWidget(index: 3),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
