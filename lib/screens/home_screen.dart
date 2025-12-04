import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodgo/cubit/home_cubit.dart';
import 'package:foodgo/cubit/home_state.dart';
import 'package:foodgo/screens/detail_screen.dart';
import 'package:foodgo/screens/search_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 236, 235, 235),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff009944),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              onTap: () {},
              child: SvgPicture.asset('assets/icons/bell.svg'),
            ),
          ),
        ],
        title: Row(
          children: [
            InkWell(
              onTap: () {},
              child: SvgPicture.asset('assets/icons/chizula.svg'),
            ),
            Spacer(),
            Text(
              'Homepage',
              style: GoogleFonts.poppins(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
          ],
        ),
      ),

      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return Center(child: Lottie.asset('assets/lottie/food.json'));
          } else if (state is HomeErrorState) {
            return Center(child: Lottie.asset('assets/lottie/error.json'));
          } else if (state is HomeSuccessState) {
            return ListView(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        readOnly: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SearchScreen(),
                            ),
                          );
                        },

                        cursorColor: Color(0xff009944),
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset('assets/icons/search.svg'),
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset('assets/icons/iks.svg'),
                          ),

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
                    ),
                    SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9),
                          color: Colors.grey,
                          image: DecorationImage(
                            image: AssetImage('assets/images/r.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Text(
                            'Today New Arivable',
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                Text(
                                  'See all',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Color(0XFF009944),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_right_rounded,
                                  color: Color(0XFF009944),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Text(
                            'Best of the today  food list update',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Color(0xff6B7280),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      height: 270,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.foods.resturants.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  foods: state.foods.resturants[index],
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 270,
                                        height: 170,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              state.foods.resturants[index].images,
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        state.foods.resturants[index].name,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Color(0xff1b1b1b),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                  
                                      SizedBox(height: 7),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.location_on_rounded,
                                            size: 15,
                                            color: Color(0xff009944),
                                          ),
                                          Text(
                                            state.foods.resturants[index].location,
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            state.foods.resturants[index].rating
                                                .toString(),
                                          ),
                                          SizedBox(width: 3),
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: Colors.amber,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Restaurant',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Color(0xff1b1b1b),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: state.foods.resturants.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(
                                foods: state.foods.resturants[index],
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                  color: Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 90,
                                          height: 90,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                state
                                                    .foods
                                                    .resturants[index]
                                                    .images,
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 15,),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 10),
                                            Text(
                                              state.foods.resturants[index].name,
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                color: Color(0xff1b1b1b),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                    
                                            SizedBox(height: 7),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.location_on_rounded,
                                                  size: 15,
                                                  color: Color(0xff009944),
                                                ),
                                                Text(
                                                  state
                                                      .foods
                                                      .resturants[index]
                                                      .location,
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 7,),
                                            SizedBox(
                                              width: 225,
                                              height: 50,
                                              child: Row(
                                                children: [
                                                  Text(
                                                    state
                                                        .foods
                                                        .resturants[index]
                                                        .rating
                                                        .toString(),
                                                  ),
                                                  SizedBox(width: 3),
                                                  Icon(
                                                    Icons.star,
                                                    size: 15,
                                                    color: Colors.amber,
                                                  ),
                                                  Spacer(),
                                                  Container(
                                                    alignment: Alignment.center,
                                                    width: 70,
                                                    height: 31,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(8),
                                                      color: Color(0xff009944),
                                                    ),
                                                    child: Text('Book',style: GoogleFonts.inter(color: Colors.white,fontSize: 12,fontWeight: FontWeight.w600),),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
