import 'package:intl/intl.dart';

/// أدوات حساب المبالغ وضريبة القيمة المضافة (السعودية 15%).
class Money {
  Money._();

  /// نسبة ضريبة القيمة المضافة.
  static const double vatRate = 0.15;

  /// مبلغ الضريبة من مجموع غير شامل الضريبة.
  static double vat(double subtotal) => subtotal * vatRate;

  /// الإجمالي شامل الضريبة.
  static double withVat(double subtotal) => subtotal + vat(subtotal);

  static final NumberFormat _fmt =
      NumberFormat.currency(locale: 'ar_SA', symbol: 'ر.س', decimalDigits: 2);

  /// تنسيق المبلغ بصيغة العملة السعودية.
  static String format(double amount) => _fmt.format(amount);

  /// تحويل الريال إلى هللات (مطلوب لـ Moyasar).
  static int toHalalas(double amountInSar) => (amountInSar * 100).round();
}
