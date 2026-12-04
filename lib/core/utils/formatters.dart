import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n_extension.dart';

abstract final class AppFormatters {
  static String _locale(BuildContext context) =>
      Localizations.localeOf(context).toLanguageTag();

  static String number(BuildContext context, num value, {int digits = 0}) {
    return NumberFormat.decimalPatternDigits(
      locale: _locale(context),
      decimalDigits: digits,
    ).format(value);
  }

  static String money(BuildContext context, num value, {int digits = 0}) {
    return NumberFormat.currency(
      locale: _locale(context),
      symbol: '৳',
      decimalDigits: digits,
    ).format(value);
  }

  static String shortDate(BuildContext context, DateTime date) {
    return DateFormat.MMMd(_locale(context)).format(date);
  }

  static String weekday(BuildContext context, DateTime date) {
    return DateFormat.E(_locale(context)).format(date);
  }

  static String time(BuildContext context, DateTime date) {
    return DateFormat.jm(_locale(context)).format(date);
  }

  static String timestamp(BuildContext context, DateTime date) {
    return '${shortDate(context, date)} · ${time(context, date)}';
  }

  static String updatedAgo(BuildContext context, DateTime date) {
    final hours = DateTime.now().difference(date).inHours.clamp(1, 72);
    return context.l10n.updatedAgo(hours);
  }

  static String areaTriplet(BuildContext context, double hectares) {
    final l10n = context.l10n;
    final decimals = hectares * 247.105;
    final acres = hectares * 2.47105;
    final decimalDigits = decimals < 100 ? 1 : 0;
    return '${number(context, decimals, digits: decimalDigits)} ${l10n.decimal}'
        ' · ${number(context, acres, digits: 2)} ${l10n.acre}'
        ' · ${number(context, hectares, digits: 2)} ${l10n.hectare}';
  }

  static String areaPrimary(BuildContext context, double hectares) {
    final decimals = hectares * 247.105;
    return '${number(context, decimals, digits: decimals < 100 ? 1 : 0)} ${context.l10n.decimal}';
  }

  static String percent(BuildContext context, num value) {
    return '${number(context, value, digits: value % 1 == 0 ? 0 : 1)}%';
  }

  static String temperature(BuildContext context, num celsius) {
    return '${number(context, celsius, digits: 0)}°C';
  }

  static String millimeters(BuildContext context, num value) {
    return '${number(context, value, digits: value % 1 == 0 ? 0 : 1)} mm';
  }

  static String days(BuildContext context, int value) {
    return '${number(context, value)} ${context.l10n.days}';
  }
}
