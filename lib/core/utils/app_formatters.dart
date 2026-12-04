import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Centralised formatters (dates, currency) for the app's current language,
/// e.g. "14 juin 2025" / "June 14, 2025". The currency is always the euro;
/// only its formatting follows the language.
class AppFormatters {
  final String locale;

  const AppFormatters(this.locale);

  factory AppFormatters.of(BuildContext context) =>
      AppFormatters(Localizations.localeOf(context).toLanguageTag());

  String fullDate(DateTime date) => DateFormat.yMMMMd(locale).format(date);
  String shortDate(DateTime date) => DateFormat.yMd(locale).format(date);
  String dayMonth(DateTime date) => DateFormat.MMMd(locale).format(date);
  String time(DateTime date) => DateFormat.jm(locale).format(date);

  String currency(num amount) => NumberFormat.currency(
    locale: locale,
    symbol: '€',
    decimalDigits: 0,
  ).format(amount);
}
