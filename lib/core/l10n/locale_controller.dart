import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('en');

  void setLocale(Locale locale) {
    if (state == locale) return;
    state = locale;
  }

  void setLanguageCode(String code) {
    setLocale(Locale(code == 'bn' ? 'bn' : 'en'));
  }

  void toggle() {
    state = state.languageCode == 'bn' ? const Locale('en') : const Locale('bn');
  }
}
