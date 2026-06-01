import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_content_cubit.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_content_state.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/settings_content_body.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/settings_content_error_view.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/settings_content_header.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/settings_content_loading_view.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsContentScreen extends StatelessWidget {
  final SettingsContentType type;

  const SettingsContentScreen({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SettingsContentCubit>()..load(type),
      child: _SettingsContentView(type: type),
    );
  }
}

class _SettingsContentView extends StatelessWidget {
  final SettingsContentType type;

  const _SettingsContentView({required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(),
      body: RefreshIndicator(
        onRefresh: () => context.read<SettingsContentCubit>().load(type),
        color: AppColors.primaryColor,
        child: BlocBuilder<SettingsContentCubit, SettingsContentState>(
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
                SettingsContentHeader(type: type),
                SizedBox(height: SizeConfig.h(16)),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _buildContentState(context, state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContentState(BuildContext context, SettingsContentState state) {
    switch (state.status) {
      case SettingsContentStatus.initial:
      case SettingsContentStatus.loading:
        return const SettingsContentLoadingView(
          key: ValueKey('settings-content-loading'),
        );
      case SettingsContentStatus.failure:
        return SettingsContentErrorView(
          key: const ValueKey('settings-content-error'),
          message: state.errorMessage ?? '',
          onRetry: () => context.read<SettingsContentCubit>().load(type),
        );
      case SettingsContentStatus.success:
        return SettingsContentBody(
          key: const ValueKey('settings-content-success'),
          content: state.content,
          type: type,
        );
    }
  }
}
