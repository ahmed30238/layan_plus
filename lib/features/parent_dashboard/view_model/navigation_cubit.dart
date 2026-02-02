import 'package:flutter_bloc/flutter_bloc.dart';

class DashBoardBottomNavCubit extends Cubit<int> {
  DashBoardBottomNavCubit() : super(0);

  void changeTab(int index) {
    emit(index);
  }
}
