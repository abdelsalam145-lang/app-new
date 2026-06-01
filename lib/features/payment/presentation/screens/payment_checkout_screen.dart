import 'package:asemaa_elkoon/core/billing/money.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/payment/data/invoice_pdf.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:flutter/material.dart';
import 'package:moyasar/moyasar.dart' as moyasar;
import 'package:printing/printing.dart';

/// المفتاح القابل للنشر من Moyasar — يُمرّر عبر:
/// --dart-define=MOYASAR_PUBLISHABLE_KEY=pk_...
const String _moyasarPublishableKey =
    String.fromEnvironment('MOYASAR_PUBLISHABLE_KEY', defaultValue: '');

/// شاشة إتمام الدفع: تعرض ودجت Moyasar الرسمي (بطاقة/مدى مع 3D-Secure)،
/// وعند نجاح الدفع تُصدر فاتورة ضريبية PDF متوافقة مع ZATCA.
class PaymentCheckoutScreen extends StatefulWidget {
  const PaymentCheckoutScreen({
    super.key,
    required this.total,
    required this.subtotal,
    required this.description,
  });

  /// الإجمالي شامل الضريبة (المبلغ المُحصّل).
  final double total;

  /// المبلغ قبل الضريبة.
  final double subtotal;
  final String description;

  static Route<void> route({
    required double total,
    required double subtotal,
    required String description,
  }) =>
      MaterialPageRoute(
        builder: (_) => PaymentCheckoutScreen(
          total: total,
          subtotal: subtotal,
          description: description,
        ),
      );

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  bool _processing = false;
  late final InvoiceData _invoice;

  bool get _moyasarReady => _moyasarPublishableKey.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _invoice = InvoiceData(
      reference: 'INV-${DateTime.now().millisecondsSinceEpoch}',
      description: widget.description,
      subtotal: widget.subtotal,
      issuedAt: DateTime.now(),
    );
  }

  Future<void> _onPaid() async {
    if (!mounted) return;
    _showSuccessDialog();
  }

  void _onMoyasarResult(dynamic result) {
    if (result is moyasar.PaymentResponse &&
        result.status == moyasar.PaymentStatus.paid) {
      _onPaid();
    } else {
      _snack('تعذّر إتمام الدفع، تأكّد من بيانات البطاقة وحاول مجددًا');
    }
  }

  Future<void> _simulatePayment() async {
    setState(() => _processing = true);
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _processing = false);
    _onPaid();
  }

  Future<void> _viewInvoice() =>
      Printing.layoutPdf(onLayout: (_) => buildPaymentInvoicePdf(_invoice));

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _showSuccessDialog() {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.check_circle,
            color: AppColors.successColor, size: 56),
        title: Text('تم السداد بنجاح',
            style: CustomFont.cairoBold(fontSize: SizeConfig.h(16))),
        content: Text(
          'تم تحصيل ${Money.format(widget.total)}. يمكنك عرض الفاتورة الضريبية.',
          style: CustomFont.cairoRegular(fontSize: SizeConfig.h(13)),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              _viewInvoice();
            },
            icon: const Icon(Icons.picture_as_pdf),
            label: Text('عرض الفاتورة الضريبية',
                style: CustomFont.cairoSemiBold(fontSize: SizeConfig.h(13))),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // close dialog
              Navigator.of(context).pop(); // back from checkout
            },
            child: Text('تم',
                style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(13),
                    color: AppColors.primaryColor)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          'إتمام الدفع',
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(20),
            vertical: SizeConfig.h(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SummaryCard(
                subtotal: widget.subtotal,
                vat: widget.total - widget.subtotal,
                total: widget.total,
                description: widget.description,
              ),
              SizedBox(height: SizeConfig.h(20)),
              if (_moyasarReady)
                _buildMoyasar()
              else
                _buildSimulation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoyasar() {
    final config = moyasar.PaymentConfig(
      publishableApiKey: _moyasarPublishableKey,
      amount: Money.toHalalas(widget.total),
      description: widget.description.isEmpty
          ? 'سداد ${_invoice.reference}'
          : widget.description,
      metadata: {'reference': _invoice.reference},
      creditCard: moyasar.CreditCardConfig(saveCard: false, manual: false),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('بيانات البطاقة',
            style: CustomFont.cairoSemiBold(fontSize: SizeConfig.h(14))),
        SizedBox(height: SizeConfig.h(8)),
        moyasar.CreditCard(
          config: config,
          locale: const moyasar.Localization.ar(),
          onPaymentResult: _onMoyasarResult,
        ),
        SizedBox(height: SizeConfig.h(8)),
        Text(
          'الدفع آمن عبر Moyasar (مدى / Apple Pay / البطاقات).',
          textAlign: TextAlign.center,
          style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(11), color: AppColors.mutedTextColor),
        ),
      ],
    );
  }

  Widget _buildSimulation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.all(SizeConfig.w(14)),
          decoration: BoxDecoration(
            color: AppColors.statusReminderBg,
            borderRadius: BorderRadius.circular(SizeConfig.w(12)),
          ),
          child: Text(
            'وضع تجريبي — لم يُفعَّل مفتاح Moyasar بعد. سيُحاكى الدفع لعرض الفاتورة.',
            style: CustomFont.cairoRegular(fontSize: SizeConfig.h(12)),
          ),
        ),
        SizedBox(height: SizeConfig.h(16)),
        CustomButton(
          text: _processing ? 'جارٍ المعالجة...' : 'محاكاة الدفع',
          isLoading: _processing,
          onPressed: _simulatePayment,
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.subtotal,
    required this.vat,
    required this.total,
    required this.description,
  });

  final double subtotal;
  final double vat;
  final double total;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (description.isNotEmpty) ...[
            Text(description,
                style: CustomFont.cairoSemiBold(fontSize: SizeConfig.h(14))),
            SizedBox(height: SizeConfig.h(12)),
          ],
          _row(context, 'المبلغ قبل الضريبة', subtotal),
          _row(context, 'ضريبة القيمة المضافة (15%)', vat),
          Divider(color: AppColors.dividerColor),
          _row(context, 'الإجمالي المستحق', total, emphasize: true),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, double value,
      {bool emphasize = false}) {
    final style = emphasize
        ? CustomFont.cairoBold(
            fontSize: SizeConfig.h(16), color: AppColors.primaryColor)
        : CustomFont.cairoRegular(
            fontSize: SizeConfig.h(13), color: AppColors.mutedTextColor);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.h(4)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(Money.format(value), style: style),
        ],
      ),
    );
  }
}
