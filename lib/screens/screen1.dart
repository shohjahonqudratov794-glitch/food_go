import 'package:flutter/material.dart';
import 'package:foodgo/screens/nextscreen.dart';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Nextscreen()),
                );
              },
              child: Image.asset(
                'assets/images/logo.png',
                width: 144,
                height: 179,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
