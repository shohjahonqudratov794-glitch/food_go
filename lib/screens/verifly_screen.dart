import 'package:flutter/material.dart';

import 'package:foodgo/screens/signup_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class VeriflyScreen extends StatefulWidget {
  const VeriflyScreen({super.key});

  @override
  State<VeriflyScreen> createState() => _VeriflyScreenState();
}

class _VeriflyScreenState extends State<VeriflyScreen> {
  List<FocusNode> focus = List.generate(6, (i) => FocusNode());

  List<TextEditingController> text = List.generate(
    6,
    (i) => TextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff009944),
        title: Text(
          'Verify OTP',
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 36),
            Text(
              'Enter your OTP which has been sent to your email and completely verify your account.',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Color(0xff838383),
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 40),
            Text(
              'Email',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),

            SizedBox(height: 8),
            TextField(
              cursorColor: Color(0xff009944),
              decoration: InputDecoration(
                hintText: 'Text your email',
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Color(0xff009944)),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                6,
                (int index) => SizedBox(
                  height: 60,
                  width: 40,
                  child: TextField(
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    keyboardType: TextInputType.number,
                    focusNode: focus[index],
                    textAlign: TextAlign.center,
                    onChanged: (value) {
                      if (value.isNotEmpty && int.tryParse(value) != null) {
                        FocusScope.of(context).requestFocus(focus[index + 1]);
                      } else {
                        FocusScope.of(context).requestFocus(focus[index - 1]);
                      }
                    },
                    controller: text[index],
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'A code has been sent to your phone',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Color(0xff838383),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignupScreen()),
                );
              },
              child: Container(
                alignment: Alignment.center,
                width: double.infinity,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xff009944),
                ),
                child: Text(
                  'Confirm',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
