import 'package:flutter/material.dart';
import '../signup_screen.dart';
import '../content_model.dart';
import '../widget_support.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  int currentIndex = 0;
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Stack to place logo above the other content
            Stack(
              children: [
                // PageView for onboarding screens
                Container(
                  height: MediaQuery.of(context).size.height * 0.75, // Adjust container size
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: contents.length,
                    onPageChanged: (int index) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                    itemBuilder: (_, i) {
                      return Padding(
                        padding: EdgeInsets.only(top: 40.0, left: 20.0, right: 20.0),
                        child: Column(
                          children: [
                            Image.asset(
                              contents[i].image,
                              height: MediaQuery.of(context).size.height * 0.4, // Adjust image size
                              width: MediaQuery.of(context).size.width,
                              fit: BoxFit.cover,  // Use BoxFit.cover to fill the space
                            ),
                            SizedBox(height: 40.0),
                            Text(
                              contents[i].title,
                              style: AppWidget.headLineTextFieldStyle(),
                            ),
                            SizedBox(height: 20.0),
                            Text(
                              contents[i].description,
                              style: AppWidget.lightTextFieldStyle(),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // Positioned logo in the top-left corner
                Positioned(
                  top: 30.0,
                  left: 10.0,
                  child: Image.asset(
                    'assets/images/ll.png', // Assurez-vous que le logo est dans le dossier assets
                    height: 60.0, // Ajustez la taille du logo selon vos besoins
                  ),
                ),
              ],
            ),
            // Page indicator (dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                contents.length,
                (index) => buildDot(index, context),
              ),
            ),
            // Next/Start button
            GestureDetector(
              onTap: () {
                if (currentIndex == contents.length - 1) {
                  Navigator.pushReplacement(
                      context, MaterialPageRoute(builder: (context) => SignUpScreen()));
                }
                _controller.nextPage(
                  duration: Duration(milliseconds: 100),
                  curve: Curves.bounceIn,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue.shade900,
                  borderRadius: BorderRadius.circular(20),
                ),
                height: 60,
                margin: EdgeInsets.all(40),
                width: double.infinity,
                child: Center(
                  child: Text(
                    currentIndex == contents.length - 1 ? "Start" : "Next",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Page indicator dot
  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10.0,
      width: currentIndex == index ? 18 : 7,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: Colors.black38,
      ),
    );
  }
}