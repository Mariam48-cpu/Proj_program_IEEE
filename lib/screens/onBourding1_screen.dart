import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:session8_program/Model/onbording_dataModel.dart';
import 'package:session8_program/screens/logIn_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Onbourding1Screen extends StatefulWidget {
   Onbourding1Screen({super.key});

  @override
  State<Onbourding1Screen> createState() => _Onbourding1ScreenState();
}

class _Onbourding1ScreenState extends State<Onbourding1Screen> {
  double currentIndex = 0;
  PageController control = PageController();

  final List<onbordingDataModel> onbordingData = [
    onbordingDataModel(
      title: "Now reading books will be easier",
      description:
          "Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
      image: "assets/Onboarding1.png",
    ),
    onbordingDataModel(
      title: "Your Bookish Soulmate Awaits",
      description:
          "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience",
      image: "assets/Onboarding2.png",
    ),
    onbordingDataModel(
      title: "Start Your Adventure",
      description:
          "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
      image: "assets/Onboarding3.png",
    ),
  ];

  Future<void> saveSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () async {
              await saveSeenOnboarding();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            child: Padding(
              padding:  EdgeInsets.only(right: 315),
              child:  Text(
                "Skip",
                style: TextStyle(
                  color: Colors.indigo,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding:  EdgeInsets.all(18.0),
        child: Column(
          children: [
            SizedBox(
              height: 300,
              child: PageView.builder(
                controller: control,
                itemCount: onbordingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index.toDouble();
                  });
                },
                itemBuilder: (context, index) {
                  final item = onbordingData[index];
                  return Image.asset(item.image!);
                },
              ),
            ),

             SizedBox(height: 20),

            DotsIndicator(
              dotsCount: onbordingData.length,
              position: currentIndex,
              decorator: DotsDecorator(
                activeColor: Colors.indigo,
                size:  Size.square(8.0),
                activeSize:  Size(18.0, 8.0),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
            ),

             SizedBox(height: 20),

            Text(
              onbordingData[currentIndex.toInt()].title!,
              textAlign: TextAlign.center,
              style:  TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

             SizedBox(height: 20),

            Text(
              onbordingData[currentIndex.toInt()].description!,
              textAlign: TextAlign.center,
              style:  TextStyle(fontSize: 16, color: Colors.grey),
            ),

             Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:  Color(0xff54408C),
                minimumSize:  Size(327, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                if (currentIndex != 2) {
                  control.nextPage(
                    duration:  Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  await saveSeenOnboarding();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
                  );
                }
              },
              child: Text(
                currentIndex != 2 ? "Continue" : "Get started",
                style:  TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

             Spacer(),
          ],
        ),
      ),
    );
  }
}
