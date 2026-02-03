import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/alerts_schedule_cubit.dart';

import '../view/widgets/alerts_page.dart';
import '../view/widgets/security_page.dart';
import '../view/widgets/settings_profile_form.dart';
import '../view/widgets/subscription_page.dart';
import 'dash_board_settings_state.dart';

class DashBoardSettingsCubit extends Cubit<DashBoardSettingsState> {
  DashBoardSettingsCubit() : super(DashBoardSettingsInitial());

  int currentIndex = 0;

  final List<Widget> _dashBoardSettingPages = [
    ProfilePage(),
    ChangePasswordScreen(),
    SubscriptionPage(),
    BlocProvider(
      create: (context) => AlertsScheduleCubit(),
      child: AlertsSchedulePage(),
    ),
  ];

  Widget get dashBoardCurrentPage => _dashBoardSettingPages[currentIndex];

  void changeCurrentIndex(int index) {
    currentIndex = index;
    emit(ChangeCurrentIndexState());
  }
}
