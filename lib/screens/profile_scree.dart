import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScree extends StatelessWidget {
  const ProfileScree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 249, 249),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff009944),
        title: Text(
          'Account',
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                SizedBox(height: 15),
                CircleAvatar(radius: 45, backgroundColor: Color(0xffc4c4c4)),
                SizedBox(height: 8),
                Text(
                  'Emmie Watson',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Color(0xff1B1B1B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'emmie1709@gmail.com',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Color(0xff838383),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 24),
                Container(
                  height: 196,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My Account',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Color(0xff1b1b1b),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/diyor.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Personal information',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/i.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Language',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Spacer(),
                            Text(
                              'English (US)',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff838383),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/qulf.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Privacy Policy',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            SvgPicture.asset('assets/icons/setting.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Setting',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                 ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notifications',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Color(0xff1b1b1b),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/bell.svg',
                              color: Color(0xff1b1b1b),
                              width: 15,
                              height: 15,
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Push Notifications',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Spacer(),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(value: true, onChanged: (value) {}),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/bell.svg',
                              color: Color(0xff1b1b1b),
                              width: 15,
                              height: 15,
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Push Notifications',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                               Spacer(),
                            Transform.scale(
                              scale: 0.5,
                              child: Switch(value: false, onChanged: (value) {}),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Container(
                  height: 124,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                            Text(
                            'More',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Color(0xff1b1b1b),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 16),
                               Row(
                          children: [
                            SvgPicture.asset('assets/icons/h.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Help Center',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xff1b1b1b),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12,),
                             Row(
                          children: [
                            SvgPicture.asset('assets/icons/out.svg'),
                            SizedBox(width: 12),
                            Text(
                              'Log Out',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Color(0xffdc1010),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
