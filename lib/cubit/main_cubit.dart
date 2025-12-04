import 'package:bloc/bloc.dart';
import 'package:foodgo/cubit/main_state.dart';

class MainCubit  extends Cubit<MainState> {
  MainCubit():super(MainInitialState(currentIndex: 0));

  void onBottomNavTap(int newIndex){
    emit(MainInitialState(currentIndex: newIndex));
  }
}