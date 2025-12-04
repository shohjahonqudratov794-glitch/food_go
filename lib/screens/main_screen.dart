import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodgo/cubit/main_cubit.dart';
import 'package:foodgo/cubit/main_state.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        if (state is MainInitialState) {
          return Scaffold(
            body: state.pages[state.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              onTap: (value) {
                context.read<MainCubit>().onBottomNavTap(value);
              },
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/icons/home.svg'),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    'assets/icons/book.svg',
                    color: Color(0xff838383),
                  ),
                  label: 'setting',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/icons/favorit.svg'),
                  label: 'favorit',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset('assets/icons/user.svg'),
                  label: 'profile',
                ),
              ],
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
