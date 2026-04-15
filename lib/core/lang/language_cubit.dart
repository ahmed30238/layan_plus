import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import '../enums/storage_enum.dart';

class LanguageCubit extends Cubit<Locale> {
  final GetStorage _storage;

  LanguageCubit({GetStorage? storage})
      : _storage = storage ?? GetStorage(),
        super(const Locale('ar')) {
    _loadSavedLanguage();
  }

  void _loadSavedLanguage() {
    final savedLang = _storage.read(StorageEnum.lang.name);
    if (savedLang != null && (savedLang == 'ar' || savedLang == 'en')) {
      emit(Locale(savedLang));
    }
  }

  Future<void> changeLanguage(String langCode) async {
    if (state.languageCode == langCode) return;
    
    await _storage.write(StorageEnum.lang.name, langCode);
    emit(Locale(langCode));
  }

  String get currentLanguageCode => state.languageCode;
}