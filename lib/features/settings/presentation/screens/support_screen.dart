import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/support_cubit.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/support_state.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_body.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_error_view.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_header_card.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_loading_view.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  static Route<void> route() =>
      MaterialPageRoute(builder: (_) => const SupportScreen());

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SupportCubit>()..load(),
      child: const _SupportView(),
    );
  }
}

class _SupportView extends StatelessWidget {
  const _SupportView();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: RefreshIndicator(
        onRefresh: () => context.read<SupportCubit>().load(),
        color: AppColors.primaryColor,
        child: BlocBuilder<SupportCubit, SupportState>(
          builder: (context, state) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(
                SizeConfig.w(20),
                SizeConfig.h(16),
                SizeConfig.w(20),
                SizeConfig.h(24),
              ),
              children: [
                const SupportHeaderCard(),
                SizedBox(height: SizeConfig.h(16)),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _buildState(context, state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildState(BuildContext context, SupportState state) {
    switch (state.status) {
      case SupportStatus.initial:
      case SupportStatus.loading:
        return const SupportLoadingView(key: ValueKey('support-loading'));
      case SupportStatus.failure:
        return SupportErrorView(
          key: const ValueKey('support-error'),
          message: state.errorMessage,
          onRetry: () => context.read<SupportCubit>().load(),
        );
      case SupportStatus.success:
        return SupportBody(
          key: const ValueKey('support-body'),
          info: state.info!,
        );
    }
  }
}
