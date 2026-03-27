import 'package:flutter/material.dart';
import 'package:session8_program/Model/profile_dataModel.dart';
import 'package:session8_program/screens/signUp_screen.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key, required this.profile, this.first = false});
  final ProfileDatamodel profile;
  final bool first;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: first
            ? Colors.transparent
            : Colors.grey.shade300,
        child: profile.leading is String 
            ? ClipOval(
                child: Image.asset(
                  profile.leading,
                  fit: BoxFit.cover,
                  width: 50,
                  height: 50,
                ),
              )
            : Icon(profile.leading, color: Color(0xff54408C),),
      ),
      title: Text(
        profile.title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      subtitle: first
          ? Text(profile.subTitle, style: TextStyle(color: Colors.grey))
          : null,
      trailing: first
          ? IconButton(
              onPressed: () {
                Navigator.pushReplacement(context, (MaterialPageRoute(builder: (context) => SignupScreen(),)));
              },
            icon: Text(
                profile.trailing,
                style: TextStyle(
                  color: profile.color,
                  fontWeight: FontWeight.bold,
                  fontSize: 16, 
                ),
              ),
          )
          : Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }
}
