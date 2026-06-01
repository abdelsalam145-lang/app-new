import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/billing/company_info.dart';
import '../../../core/billing/money.dart';
import '../../../core/billing/zatca_qr.dart';

/// بيانات الدفعة المطلوب إصدار فاتورة ضريبية مبسطة لها.
class InvoiceData {
  const InvoiceData({
    required this.reference,
    required this.description,
    required this.subtotal,
    required this.issuedAt,
    this.customerName,
  });

  final String reference;
  final String description;

  /// المبلغ قبل الضريبة.
  final double subtotal;
  final DateTime issuedAt;
  final String? customerName;

  double get vat => Money.vat(subtotal);
  double get total => Money.withVat(subtotal);
}

/// يبني فاتورة ضريبية مبسطة (PDF) متوافقة مع متطلبات هيئة الزكاة، مع رمز QR.
/// يُستخدم خط Cairo المضمّن في التطبيق. يعيد بايتات الملف للعرض/المشاركة.
Future<Uint8List> buildPaymentInvoicePdf(
  InvoiceData invoice, {
  CompanyInfo company = CompanyInfo.asemaaElkoon,
}) async {
  final regular = pw.Font.ttf(
    await rootBundle.load('assets/fonts/Cairo/static/Cairo-Regular.ttf'),
  );
  final bold = pw.Font.ttf(
    await rootBundle.load('assets/fonts/Cairo/static/Cairo-Bold.ttf'),
  );
  final theme = pw.ThemeData.withFont(base: regular, bold: bold);

  const brand = PdfColor.fromInt(0xFF214493);
  const grey = PdfColor.fromInt(0xFF757575);
  const lightBg = PdfColor.fromInt(0xFFE6EFFE);
  const border = PdfColor.fromInt(0xFFE8E8E8);

  final df = DateFormat('yyyy/MM/dd', 'ar');

  final qrData = ZatcaQr.tlvBase64(
    sellerName: company.name,
    vatNumber: company.vatNumber,
    timestamp: invoice.issuedAt,
    total: invoice.total,
    vatTotal: invoice.vat,
  );

  final doc = pw.Document(theme: theme);

  pw.Widget infoLine(String label, String value) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 2),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 90,
              child: pw.Text(label,
                  style: const pw.TextStyle(color: grey, fontSize: 9)),
            ),
            pw.Expanded(
              child: pw.Text(value,
                  style:
                      pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9)),
            ),
          ],
        ),
      );

  pw.Widget totalRow(String label, String value, {bool emphasize = false}) =>
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 3),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(label,
                style: pw.TextStyle(
                    fontSize: emphasize ? 12 : 10,
                    fontWeight:
                        emphasize ? pw.FontWeight.bold : pw.FontWeight.normal,
                    color: emphasize ? brand : null)),
            pw.Text(value,
                style: pw.TextStyle(
                    fontSize: emphasize ? 12 : 10,
                    fontWeight:
                        emphasize ? pw.FontWeight.bold : pw.FontWeight.normal,
                    color: emphasize ? brand : null)),
          ],
        ),
      );

  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      textDirection: pw.TextDirection.rtl,
      margin: const pw.EdgeInsets.all(36),
      build: (ctx) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          // ترويسة الشركة
          pw.Container(
            padding: const pw.EdgeInsets.all(14),
            decoration: const pw.BoxDecoration(color: lightBg),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(company.name,
                    style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 16,
                        color: brand)),
                pw.SizedBox(height: 3),
                pw.Text('الرقم الضريبي: ${company.vatNumber}',
                    style: const pw.TextStyle(color: grey, fontSize: 9)),
                if (company.crNumber.replaceAll('0', '').isNotEmpty)
                  pw.Text('السجل التجاري: ${company.crNumber}',
                      style: const pw.TextStyle(color: grey, fontSize: 9)),
                if (company.address.isNotEmpty)
                  pw.Text(company.address,
                      style: const pw.TextStyle(color: grey, fontSize: 9)),
              ],
            ),
          ),
          pw.SizedBox(height: 12),
          pw.Center(
            child: pw.Text('فاتورة ضريبية مبسطة',
                style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold, fontSize: 16, color: brand)),
          ),
          pw.Center(
            child: pw.Text('Simplified Tax Invoice',
                textDirection: pw.TextDirection.ltr,
                style: const pw.TextStyle(color: grey, fontSize: 10)),
          ),
          pw.SizedBox(height: 10),
          // بيانات الفاتورة
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: border),
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                infoLine('رقم الفاتورة', invoice.reference),
                infoLine('التاريخ', df.format(invoice.issuedAt)),
                if (invoice.customerName != null &&
                    invoice.customerName!.isNotEmpty)
                  infoLine('العميل', invoice.customerName!),
                infoLine('البيان', invoice.description),
              ],
            ),
          ),
          pw.SizedBox(height: 16),
          // المجاميع + رمز QR
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.BarcodeWidget(
                    barcode: pw.Barcode.qrCode(),
                    data: qrData,
                    width: 110,
                    height: 110,
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text('رمز الفاتورة الإلكترونية',
                      style: const pw.TextStyle(color: grey, fontSize: 8)),
                ],
              ),
              pw.Spacer(),
              pw.SizedBox(
                width: 220,
                child: pw.Column(
                  children: [
                    totalRow('المجموع قبل الضريبة', Money.format(invoice.subtotal)),
                    totalRow('ضريبة القيمة المضافة (15%)',
                        Money.format(invoice.vat)),
                    pw.Divider(color: border),
                    totalRow('الإجمالي المدفوع', Money.format(invoice.total),
                        emphasize: true),
                  ],
                ),
              ),
            ],
          ),
          pw.Spacer(),
          pw.Center(
            child: pw.Text('شكرًا لتعاملكم مع ${company.name}',
                style: const pw.TextStyle(color: grey, fontSize: 10)),
          ),
        ],
      ),
    ),
  );

  return doc.save();
}
