import 'package:foodgo/model/food_model.dart';

abstract class SearchState {}


class SearchInitialState extends SearchState {}

class SearchLoadingState extends SearchState {}

class SearchErrorState extends SearchState {}

class SearchSuccesState extends SearchState {
  final List<Resturant> data;

  SearchSuccesState({required this.data});
}