import 'package:asemaa_elkoon/core/billing/money.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/payment/presentation/screens/payment_checkout_screen.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// شاشة إدخال مبلغ السداد والبيان، ثم المتابعة لبوابة الدفع.
class PaymentAmountScreen extends StatefulWidget {
  const PaymentAmountScreen({super.key, this.initialDescription});

  /// بيان مبدئي اختياري (مثلاً: "تجديد اشتراك صيانة المصعد").
  final String? initialDescription;

  static Route<void> route({String? initialDescription}) => MaterialPageRoute(
        builder: (_) =>
            PaymentAmountScreen(initialDescription: initialDescription),
      );

  @override
  State<PaymentAmountScreen> createState() => _PaymentAmountScreenState();
}

class _PaymentAmountScreenState extends State<PaymentAmountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _descriptionController =
        TextEditingController(text: widget.initialDescription ?? '');
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  double get _total => double.tryParse(_amountController.text.trim()) ?? 0;

  void _proceed() {
    if (!_formKey.currentState!.validate()) return;
    final total = _total;
    final subtotal = total / (1 + Money.vatRate);
    Navigator.of(context).push(
      PaymentCheckoutScreen.route(
        total: total,
        subtotal: subtotal,
        description: _descriptionController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = _total / (1 + Money.vatRate);
    final vat = _total - subtotal;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          'السداد الإلكتروني',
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'المبلغ الإجمالي (شامل الضريبة)',
                  style: CustomFont.cairoSemiBold(fontSize: SizeConfig.h(14)),
                ),
                SizedBox(height: SizeConfig.h(8)),
                TextFormField(
                  controller: _amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  onChanged: (_) => setState(() {}),
                  style: CustomFont.cairoBold(fontSize: SizeConfig.h(18)),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    suffixText: 'ر.س',
                    suffixStyle: CustomFont.cairoMedium(
                      fontSize: SizeConfig.h(14),
                      color: AppColors.mutedTextColor,
                    ),
                    filled: true,
                    fillColor: AppColors.babyblue,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(SizeConfig.w(14)),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(16),
                      vertical: SizeConfig.h(14),
                    ),
                  ),
                  validator: (v) {
                    final value = double.tryParse((v ?? '').trim());
                    if (value == null || value <= 0) {
                      return 'أدخل مبلغًا صحيحًا أكبر من صفر';
                    }
                    return null;
                  },
                ),
                SizedBox(height: SizeConfig.h(20)),
                Text(
                  'البيان',
                  style: CustomFont.cairoSemiBold(fontSize: SizeConfig.h(14)),
                ),
                SizedBox(height: SizeConfig.h(8)),
                TextFormField(
                  controller: _descriptionController,
                  style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
                  decoration: InputDecoration(
                    hintText: 'مثال: تجديد اشتراك صيانة المصعد',
                    filled: true,
                    fillColor: AppColors.babyblue,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(SizeConfig.w(14)),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(16),
                      vertical: SizeConfig.h(14),
                    ),
                  ),
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? 'أدخل بيان الدفعة' : null,
                ),
                SizedBox(height: SizeConfig.h(24)),
                if (_total > 0) ...[
                  _SummaryRow(label: 'المبلغ قبل الضريبة', value: subtotal),
                  _SummaryRow(label: 'ضريبة القيمة المضافة (15%)', value: vat),
                  Divider(color: AppColors.dividerColor),
                  _SummaryRow(
                      label: 'الإجمالي', value: _total, emphasize: true),
                  SizedBox(height: SizeConfig.h(24)),
                ],
                CustomButton(text: 'متابعة للدفع', onPressed: _proceed),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final double value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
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
