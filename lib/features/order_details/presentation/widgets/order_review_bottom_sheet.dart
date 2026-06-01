import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_review_stars.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_form_widgets/form_drag_handle.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

Future<void> showOrderReviewBottomSheet({
  required BuildContext context,
  required Future<bool> Function(int rate, String comment) onSubmit,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => OrderReviewBottomSheet(onSubmit: onSubmit),
  );
}

class OrderReviewBottomSheet extends StatefulWidget {
  final Future<bool> Function(int rate, String comment) onSubmit;

  const OrderReviewBottomSheet({super.key, required this.onSubmit});

  @override
  State<OrderReviewBottomSheet> createState() => _OrderReviewBottomSheetState();
}

class _OrderReviewBottomSheetState extends State<OrderReviewBottomSheet> {
  final TextEditingController _commentController = TextEditingController();
  int _selectedRate = 0;
  bool _isSubmitting = false;
  bool _showRateValidation = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SizeConfig.w(28)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.w(24),
            SizeConfig.h(12),
            SizeConfig.w(24),
            SizeConfig.h(20) + bottomPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const FormDragHandle(),
              SizedBox(height: SizeConfig.h(24)),
              Text(
                loc.order_review_title,
                textAlign: TextAlign.center,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(24),
                  color: const Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: SizeConfig.h(10)),
              Text(
                loc.order_review_question,
                textAlign: TextAlign.center,
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(15),
                  color: AppColors.mutedTextColor,
                ),
              ),
              SizedBox(height: SizeConfig.h(24)),
              Center(
                child: OrderReviewStars(
                  rating: _selectedRate,
                  readOnly: false,
                  onChanged: (value) {
                    setState(() {
                      _selectedRate = value;
                      _showRateValidation = false;
                    });
                  },
                ),
              ),
              if (_showRateValidation) ...[
                SizedBox(height: SizeConfig.h(10)),
                Text(
                  loc.order_review_rating_required,
                  textAlign: TextAlign.center,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(12),
                    color: AppColors.errorColor,
                  ),
                ),
              ],
              SizedBox(height: SizeConfig.h(28)),
              Text(
                loc.order_review_comment_label,
                textAlign: TextAlign.right,
                style: CustomFont.cairoSemiBold(
                  fontSize: SizeConfig.h(16),
                  color: const Color(0xFF111827),
                ),
              ),
              SizedBox(height: SizeConfig.h(12)),
              TextField(
                controller: _commentController,
                maxLines: 5,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  hintText: loc.order_review_comment_hint,
                  hintStyle: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(15),
                    color: AppColors.mutedTextColor.withValues(alpha: 0.72),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(SizeConfig.w(24)),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(SizeConfig.w(24)),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(SizeConfig.w(24)),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.w(18),
                    vertical: SizeConfig.h(18),
                  ),
                ),
                style: CustomFont.cairoRegular(
                  fontSize: SizeConfig.h(15),
                  color: const Color(0xFF0F172A),
                ),
              ),
              SizedBox(height: SizeConfig.h(22)),
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  disabledBackgroundColor: AppColors.primaryColor.withValues(
                    alpha: 0.45,
                  ),
                  elevation: 0,
                  minimumSize: Size.fromHeight(SizeConfig.h(56)),
                  shape: AppButtonStyles.roundedShape(),
                ),
                child: _isSubmitting
                    ? SizedBox(
                        width: SizeConfig.w(20),
                        height: SizeConfig.w(20),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(
                        loc.order_review_submit,
                        style: CustomFont.cairoBold(
                          fontSize: SizeConfig.h(16),
                          color: Colors.white,
                        ),
                      ),
              ),
              SizedBox(height: SizeConfig.h(10)),
              TextButton(
                onPressed: _isSubmitting
                    ? null
                    : () => Navigator.of(context).maybePop(),
                child: Text(
                  loc.order_review_later,
                  style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(16),
                    color: AppColors.mutedTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_selectedRate <= 0) {
      setState(() => _showRateValidation = true);
      return;
    }

    setState(() => _isSubmitting = true);
    final success = await widget.onSubmit(
      _selectedRate,
      _commentController.text.trim(),
    );
    if (!mounted) return;

    setState(() => _isSubmitting = false);
    if (success) {
      Navigator.of(context).maybePop();
    }
  }
}
