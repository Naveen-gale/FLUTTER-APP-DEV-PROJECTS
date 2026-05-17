import 'package:catapp/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:catapp/main.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // Trigger fade-in animation after short delay
    Future.delayed(const Duration(milliseconds: 400), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text(" UNChat"),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Animated chat icon
          TweenAnimationBuilder(
            tween: Tween<double>(begin: mq.height * 0.1, end: mq.height * 0.3),
            duration: const Duration(seconds: 1),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Positioned(
                top: value,
                left: mq.width * 0.25,
                width: mq.width * 0.5,
                child: AnimatedOpacity(
                  opacity: _opacity,
                  duration: const Duration(seconds: 1),
                  child: const Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 200,
                    color: Colors.blueAccent,
                  ),
                ),
              );
            },
          ),

          // Bottom Google Login Button
          Positioned(
            bottom: mq.height * 0.1,
            left: mq.width * 0.25,
            width: mq.width * 0.5,
            child: ElevatedButton.icon(
              onPressed: () {
                // Navigate to Home Screen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );

                // TODO: Add Google Sign-In functionality here
              },
              icon: const FaIcon(
                FontAwesomeIcons.google,
                color: Color.fromARGB(255, 24, 93, 139),
                size: 28,
              ),
              label: const Text(
                "Login with Google",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 219, 214, 214),
                foregroundColor: Colors.black87,
                elevation: 3,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
