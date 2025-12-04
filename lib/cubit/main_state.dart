import 'package:flutter/material.dart';
import 'package:foodgo/screens/home_screen.dart';
import 'package:foodgo/screens/profile_scree.dart';

abstract class MainState {}

class MainInitialState extends MainState {
  int currentIndex;

 List<Widget>pages=[
  HomeScreen(),
  Scaffold(
    body: Center(child: Text('bu pageda malumot yoq '),),
  ),
    Scaffold(
    body: Center(child: Text('like qoyilgamlar \n hali mavjud emas'),),
  ),
   ProfileScree(),
 ];

  MainInitialState({required this.currentIndex});
}
class MainLoadingState extends MainState {}
class MainSucsseState extends MainState {}
