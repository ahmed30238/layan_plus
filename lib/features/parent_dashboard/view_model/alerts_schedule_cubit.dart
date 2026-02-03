import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'alerts_schedule_state.dart';

class AlertsScheduleCubit extends Cubit<AlertsScheduleState> {
  AlertsScheduleCubit() : super(AlertsScheduleInitial()) {
    loadSettings();
  }

  Map<String, bool> bedtimeSchedule = {
    'الأحد': true,
    'الاثنين': true,
    'الثلاثاء': true,
    'الأربعاء': true,
    'الخميس': true,
    'الجمعة': false,
  };

  Map<String, String> bedtimeTime = {
    'الأحد': '07:30',
    'الاثنين': '07:30',
    'الثلاثاء': '07:30',
    'الأربعاء': '07:30',
    'الخميس': '07:30',
    'الجمعة': '08:00',
  };

  Map<String, bool> familyTimeSchedule = {
    'الأحد': false,
    'الاثنين': false,
    'الثلاثاء': false,
    'الأربعاء': false,
    'الخميس': false,
    'الجمعة': true,
  };

  Map<String, String> familyTimeTime = {
    'الأحد': '04:00',
    'الاثنين': '04:00',
    'الثلاثاء': '04:00',
    'الأربعاء': '04:00',
    'الخميس': '04:00',
    'الجمعة': '04:00',
  };

  bool newStoriesNotif = false;
  bool childAchievementsNotif = true;
  bool appUpdatesNotif = true;

  void loadSettings() {
    emit(AlertsScheduleLoading());

    // TODO: Load from your backend/local storage
    // For now, using default values already set above

    emit(AlertsScheduleUpdated());
  }

  void toggleBedtimeSchedule(String day) {
    bedtimeSchedule[day] = !(bedtimeSchedule[day] ?? false);
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void toggleFamilyTimeSchedule(String day) {
    familyTimeSchedule[day] = !(familyTimeSchedule[day] ?? false);
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void toggleNewStoriesNotif() {
    newStoriesNotif = !newStoriesNotif;
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void toggleChildAchievementsNotif() {
    childAchievementsNotif = !childAchievementsNotif;
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void toggleAppUpdatesNotif() {
    appUpdatesNotif = !appUpdatesNotif;
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void updateBedtimeTime(String day, String time) {
    bedtimeTime[day] = time;
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  void updateFamilyTime(String day, String time) {
    familyTimeTime[day] = time;
    emit(AlertsScheduleUpdated());
    _saveSettings();
  }

  Future<void> _saveSettings() async {
    // TODO: Implement your save logic here
    // Example:
    // await SettingsRepository.saveScheduleSettings({
    //   'bedtimeSchedule': bedtimeSchedule,
    //   'bedtimeTime': bedtimeTime,
    //   'familyTimeSchedule': familyTimeSchedule,
    //   'familyTimeTime': familyTimeTime,
    //   'newStoriesNotif': newStoriesNotif,
    //   'childAchievementsNotif': childAchievementsNotif,
    //   'appUpdatesNotif': appUpdatesNotif,
    // });

    debugPrint('Settings saved');
  }
}
