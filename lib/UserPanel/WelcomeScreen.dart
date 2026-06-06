import 'package:flutter/material.dart';
import 'package:miniproject/UserPanel/HomeScreen.dart';
import 'package:miniproject/UserPanel/SignUpScreen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  List<Map<String, dynamic>> onboardingData = [
    {
      "image": "assets/images/onboard1.png",
      "title": "Welcome to TinyNest",
      "desc": "Best products for\n your little ones ❤️",
      "color": Color(0xFFFEF1F3),
      "txt": Color.fromARGB(255, 243, 92, 130),
    },
    {
      "image": "assets/images/onboard2.png",
      "title": "Safe & Trusted",
      "desc": "Quality products for\n your baby care ❤️",
      "color": Color.fromARGB(198, 248, 233, 252),
      "txt": Color.fromARGB(255, 141, 69, 248),
    },
    {
      "image": "assets/images/onboard3.png",
      "title": "Fast Delivery",
      "desc": "Get everything at\n your doorstep 🚚",
      "color": Color.fromARGB(255, 249, 237, 246),
      "txt": Color.fromARGB(255, 26, 125, 192)
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: onboardingData[currentIndex]["color"],
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _controller,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    height: 300,
                    color: onboardingData[index]["color"].withOpacity(0.15),
                    child: Image.asset(
                      onboardingData[index]["image"],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),

            Expanded(
              flex: 2,
              child: Column(
                children: [

                  const SizedBox(height: 30),

                  Text(
                    onboardingData[currentIndex]["title"],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: onboardingData[currentIndex]["txt"],
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      onboardingData[currentIndex]["desc"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 80, 71, 71),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentIndex == index ? 14 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentIndex == index
                              ? onboardingData[currentIndex]["txt"]
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        // ✅ UPDATED SKIP (1st screen par hide)
                        currentIndex == 0
                            ? const SizedBox(width: 60) // space maintain
                            : TextButton(
                                onPressed: () {
                                  if (currentIndex > 0) {
                                    _controller.previousPage(
                                      duration:
                                          const Duration(milliseconds: 400),
                                      curve: Curves.easeInOut,
                                    );
                                  }
                                },
                                child: const Text(
                                  "Skip",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color:
                                        Color.fromARGB(255, 80, 71, 71),
                                  ),
                                ),
                              ),

                        // Next / Get Started
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                onboardingData[currentIndex]["txt"],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                          ),
                          onPressed: () {
                            if (currentIndex ==
                                onboardingData.length - 1) {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (context) {
                                      return HomeScreen();
                                    }),
                                (route) => false,
                              );
                            } else {
                              _controller.nextPage(
                                duration:
                                    const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Text(
                            currentIndex ==
                                    onboardingData.length - 1
                                ? "Get Started →"
                                : "Next →",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}