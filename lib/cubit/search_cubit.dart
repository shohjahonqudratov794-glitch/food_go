import 'dart:convert';


import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/cubit/search_state.dart';
import 'package:foodgo/model/food_model.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitialState());

  Future<void> searchResturant(String input) async {
    try {
      emit(SearchLoadingState());
      final result = await rootBundle.loadString('assets/mock/mock_data.json');

      final temp = json.decode(result);
  
      final FoodModel data=FoodModel.fromJson(temp);

      Set<Resturant> searchItems ={};

      for (var i = 0; i < data.resturants.length; i++) {
        if(data.resturants[i].name.toLowerCase().contains(input.toLowerCase())){
         searchItems.add(data.resturants[i]);
        }
      }
   emit(SearchSuccesState(data: searchItems.toList()));
    } catch (e) {
      emit(SearchErrorState());
    }
  }
}
