import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/custom_elvated_button.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianSubmitBar extends StatelessWidget {
  final String label;
  final VoidCallback onSubmit;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryPressed;
  final bool enableLoading;

  const TechnicianSubmitBar({
    super.key,
    required this.label,
    required this.onSubmit,
    this.secondaryLabel,
    this.onSecondaryPressed,
    this.enableLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          SizeConfig.w(20),
          SizeConfig.h(8),
          SizeConfig.w(20),
          SizeConfig.h(16),
        ),
        child:
            BlocBuilder<TechnicianOrderActionCubit, TechnicianOrderActionState>(
              builder: (context, state) {
                final isLoading =
                    enableLoading && state is TechnicianOrderActionSubmitting;

                return Row(
                  children: [
                    if (secondaryLabel != null &&
                        onSecondaryPressed != null) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading ? null : onSecondaryPressed,
                          child: Text(secondaryLabel!),
                        ),
                      ),
                      SizedBox(width: SizeConfig.w(12)),
                    ],
                    Expanded(
                      flex: secondaryLabel == null ? 1 : 2,
                      child: CustomButton(
                        text: label,
                        isLoading: isLoading,
                        onPressed: isLoading ? () {} : onSubmit,
                      ),
                    ),
                  ],
                );
              },
            ),
      ),
    );
  }
}
