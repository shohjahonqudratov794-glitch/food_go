import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/cubit/home_cubit.dart';
import 'package:foodgo/cubit/main_cubit.dart';
import 'package:foodgo/cubit/search_cubit.dart';
import 'package:foodgo/cubit/storage_cubit.dart';
import 'package:foodgo/screens/main_screen.dart';


void main() {
  runApp(MultiBlocProvider(providers: [
    BlocProvider(create: (context)=> HomeCubit()),
     BlocProvider(create: (context)=> SearchCubit()),
          BlocProvider(create: (context)=> MainCubit()),
               BlocProvider(create: (context)=> StorageCubit()),
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //  ЫФСВ This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.light(primary: Color(0xff009944)),
      ),
      home: MainScreen(),
    );
  }
}

