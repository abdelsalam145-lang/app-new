import 'dart:convert';
import 'dart:typed_data';

/// توليد بيانات رمز QR المتوافق مع هيئة الزكاة والضريبة والجمارك (ZATCA)
/// للفاتورة الضريبية المبسطة — المرحلة الأولى.
///
/// الترميز TLV: لكل حقل [tag][length][UTF-8 value]، ثم Base64 للسلسلة كاملة.
/// الحقول الخمسة الإلزامية:
///   1) اسم البائع
///   2) الرقم الضريبي للبائع
///   3) الطابع الزمني للفاتورة (ISO-8601, Zulu)
///   4) إجمالي الفاتورة شامل ضريبة القيمة المضافة
///   5) إجمالي ضريبة القيمة المضافة
class ZatcaQr {
  ZatcaQr._();

  static String tlvBase64({
    required String sellerName,
    required String vatNumber,
    required DateTime timestamp,
    required double total,
    required double vatTotal,
  }) {
    final fields = <int, String>{
      1: sellerName,
      2: vatNumber,
      3: _isoZulu(timestamp),
      4: total.toStringAsFixed(2),
      5: vatTotal.toStringAsFixed(2),
    };

    final builder = BytesBuilder();
    fields.forEach((tag, value) {
      final valueBytes = utf8.encode(value);
      builder.addByte(tag);
      builder.addByte(valueBytes.length);
      builder.add(valueBytes);
    });

    return base64.encode(builder.toBytes());
  }

  /// تنسيق الطابع الزمني ISO-8601 بتوقيت UTC بدون أجزاء الثانية: 2026-06-01T12:30:00Z
  static String _isoZulu(DateTime dt) {
    final u = dt.toUtc();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${u.year.toString().padLeft(4, '0')}-${two(u.month)}-${two(u.day)}'
        'T${two(u.hour)}:${two(u.minute)}:${two(u.second)}Z';
  }
}
