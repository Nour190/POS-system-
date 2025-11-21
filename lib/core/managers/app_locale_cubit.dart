import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../localization/app_locale_manager.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(AppLocaleManager.fallbackLocale);

  void changeLocale(Locale locale) {
    emit(locale);
  }

  void toggleLocale() {
    final newLocale = state.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en', 'US');
    emit(newLocale);
  }
}
