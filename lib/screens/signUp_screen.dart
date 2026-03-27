import 'package:flutter/material.dart';
import 'package:session8_program/screens/logIn_screen.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}
class _SignupScreenState extends State<SignupScreen> {
  var emailController = TextEditingController();
  var nameController = TextEditingController();
  var passwordController = TextEditingController();
  bool isVisibility = false;
  var formKey = GlobalKey<FormState>();
  bool isRegisterPressed = false; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("")),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              children: [
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Sign Up",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Create account and choose favorite menu",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Name",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: nameController,
                  autovalidateMode: isRegisterPressed
                      ? AutovalidateMode.always
                      : AutovalidateMode.disabled,
                  validator: (value) => value!.isEmpty
                      ? "Name must not be empty"
                      : value.length < 6
                      ? "Name must be at least 5 characters"
                      : null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: " your Name",
                    fillColor: Colors.grey,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Email",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: emailController,
                  autovalidateMode: isRegisterPressed
                      ? AutovalidateMode.always
                      : AutovalidateMode.disabled,
                  validator: (value) => value!.isEmpty
                      ? "Email must not be empty"
                      : value.contains("@")
                      ? null
                      : "Email must be valid",
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: " your Email",
                    fillColor: Colors.grey,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Password",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
                SizedBox(height: 5),
                TextFormField(
                  controller: passwordController,
                  autovalidateMode: isRegisterPressed
                      ? AutovalidateMode.always
                      : AutovalidateMode.disabled,
                  validator: (value) => value!.isEmpty
                      ? "Password must not be empty"
                      : value.length < 6
                      ? "Password must be at least 6 characters"
                      : null,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: " your Password",
                    fillColor: Colors.grey,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isVisibility = !isVisibility;
                        });
                      },
                      icon: Icon(
                        isVisibility ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
                  obscureText: !isVisibility,
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff54408C),
                    minimumSize: Size(327, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(48),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      isRegisterPressed = true; 
                    });
                    if (formKey.currentState!.validate()) {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    }
                  },
                  child: Text(
                    "Register",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      " Have an account?",
                      style: TextStyle(color: Colors.grey),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text("Sign In"),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Column(
                  children: [
                    Text("By Clicking Register You agree to our"),
                    TextButton(
                      onPressed: () {},
                      child: Text("Terms and Data Policy"),
                    ),
                  ],
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
