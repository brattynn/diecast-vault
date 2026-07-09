import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static String format(double amount, {String currencyCode = 'USD'}) {
    final symbol = _symbolFor(currencyCode);
    final format = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return format.format(amount);
  }

  static String _symbolFor(String currencyCode) {
    switch (currencyCode.toUpperCase()) {
      case 'USD':
        return r'$';
      case 'CAD':
        return r'CA$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'AUD':
        return r'AU$';
      default:
        return '$currencyCode ';
    }
  }
}
