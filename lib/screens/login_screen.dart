import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:foodgo/screens/forget_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff009944),
        title: Text(
          'Log In',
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
            Text(
              'Password',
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
                hintText: 'Text your password',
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
              children: [
                Checkbox(
                  activeColor: Colors.lightGreenAccent,
                  checkColor: Colors.white,
                  value: true,
                  onChanged: (qiymat) {},
                ),
                Text(
                  'Remember me',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Color(0xff1B1B1B),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgetScreen()),
                    );
                  },
                  child: Text(
                    'Forgot password?',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Color(0xff838383),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
            Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff009944),
              ),
              child: Text(
                'Log In',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(width: 200, height: 1, color: Color(0xff838383)),
                SizedBox(width: 5),
                Text(
                  'Or',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Color(0xff838383),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 5),
                Container(width: 200, height: 1, color: Color(0xff838383)),
              ],
            ),
            SizedBox(height: 40),
            Container(
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Color(0xffEDEDED)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/g.svg'),
                  SizedBox(width: 8),
                  Text(
                    'Continue with Google',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Color(0xffEDEDED)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/icons/f.svg'),
                  SizedBox(width: 8),
                  Text(
                    'Continue with Facebook',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Dont’t have an account? ',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Color(0xff838383),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'Register',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Color(0xff007DFC),
                      fontWeight: FontWeight.w400,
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
