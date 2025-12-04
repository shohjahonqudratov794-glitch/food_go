import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/cubit/home_state.dart';
import 'package:foodgo/model/food_model.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit():super(HomeLoadingState()){
    getResturants();
  }
  Future<void>getResturants()async{
    try {
      await Future.delayed(Duration(seconds: 3));
      final result =await rootBundle.loadString('assets/mock/mock_data.json');
   final temp=json.decode(result);
   final data =FoodModel.fromJson(temp);
   emit(HomeSuccessState(foods: data));
    } catch (e) {
      emit(HomeErrorState());
    }
  }
}