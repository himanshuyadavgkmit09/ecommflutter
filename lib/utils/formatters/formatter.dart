import 'package:intl/intl.dart';

class HFormatter {
  HFormatter._(); //to avoid instances

  static String formatCurrency(
    double amount, {
    String locale = 'en_US',
    String symbol = '\$',
  }) {
    final format = NumberFormat.currency(locale: locale, symbol: symbol);
    return format.format(amount);
  }

  static String formatDate(DateTime date, {String pattern = 'yMMMd'}) {
    final format = DateFormat(pattern);
    return format.format(date);
  }

  static String formatNumber(
    double number, {
    String locale = 'en_US',
    int decimalDigits = 2,
  }) {
    final format = NumberFormat.decimalPattern(locale);
    format.minimumFractionDigits = decimalDigits;
    format.maximumFractionDigits = decimalDigits;
    return format.format(number);
  }

  static String formatPhoneNumber(
    String phoneNumber, {
    String locale = 'en_US',
  }) {
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)}-${phoneNumber.substring(6, 10)}';
    } else if (phoneNumber.length == 11) {
      return '+${phoneNumber.substring(0, 1)} (${phoneNumber.substring(1, 4)}) ${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7, 11)}';
    } else {
      return phoneNumber; //return as is if not 10 or 11 digits
    }
  }
}

class phonePattern {}
