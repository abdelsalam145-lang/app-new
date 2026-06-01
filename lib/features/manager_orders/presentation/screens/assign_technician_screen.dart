import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/assign_technician_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/assign_technician_state.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AssignTechnicianScreen extends StatelessWidget {
  final int orderId;
  final String managerCity;

  const AssignTechnicianScreen({
    super.key,
    required this.orderId,
    required this.managerCity,
  });

  static Route<bool> route({
    required int orderId,
    required String managerCity,
  }) {
    return MaterialPageRoute<bool>(
      builder: (_) => BlocProvider(
        create: (_) => di.sl<AssignTechnicianCubit>()..loadWorkers(managerCity),
        child: AssignTechnicianScreen(
          orderId: orderId,
          managerCity: managerCity,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          loc.manager_assign_technician,
          style: CustomFont.cairoBold(
            color: AppColors.primaryColor,
            fontSize: SizeConfig.h(18),
          ),
        ),
        onBackPressed: () => Navigator.of(context).pop(false),
      ),
      body: BlocConsumer<AssignTechnicianCubit, AssignTechnicianState>(
        listenWhen: (_, curr) =>
            curr is AssignTechnicianDone ||
            (curr is AssignTechnicianLoaded && curr.assignError != null),
        listener: (context, state) {
          if (state is AssignTechnicianDone) {
            Navigator.of(context).pop(true);
          } else if (state is AssignTechnicianLoaded &&
              state.assignError != null) {
            AppSnackBar.error(context, state.assignError!);
          }
        },
        builder: (context, state) {
          if (state is AssignTechnicianLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AssignTechnicianFetchError) {
            return SomethingWentWrong(
              message: state.message,
              onRetry: () => context.read<AssignTechnicianCubit>().loadWorkers(
                managerCity,
              ),
            );
          }

          if (state is AssignTechnicianLoaded) {
            if (state.workers.isEmpty) {
              return Center(
                child: Text(
                  loc.manager_no_technicians_available,
                  style: CustomFont.cairoMedium(
                    fontSize: SizeConfig.h(15),
                    color: AppColors.mutedTextColor,
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(20),
                vertical: SizeConfig.h(16),
              ),
              itemCount: state.workers.length,
              separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
              itemBuilder: (context, index) {
                final worker = state.workers[index];
                return _WorkerTile(
                  worker: worker,
                  isBusy: state.busyWorkerId == worker.id,
                  onTap: () => context.read<AssignTechnicianCubit>().assign(
                    orderId: orderId,
                    workerId: worker.id,
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _WorkerTile extends StatelessWidget {
  final WorkerSummaryEntity worker;
  final bool isBusy;
  final VoidCallback onTap;

  const _WorkerTile({
    required this.worker,
    required this.isBusy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: isBusy ? null : onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: isBusy ? 0.6 : 1.0,
        child: Container(
          padding: EdgeInsets.all(SizeConfig.w(16)),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.cardBorderColor),
            borderRadius: BorderRadius.circular(SizeConfig.w(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: SizeConfig.w(10),
                offset: Offset(0, SizeConfig.h(3)),
              ),
            ],
          ),
          child: Row(
            children: [
              _WorkerAvatar(worker: worker),
              SizedBox(width: SizeConfig.w(14)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      worker.name,
                      style: CustomFont.cairoBold(
                        fontSize: SizeConfig.h(16),
                        color: AppColors.onSurfaceColor,
                      ),
                    ),
                    if (worker.averageRate != null) ...[
                      SizedBox(height: SizeConfig.h(4)),
                      _WorkerRatingRow(rate: worker.averageRate!),
                    ],
                    if (worker.isAvailable) ...[
                      SizedBox(height: SizeConfig.h(5)),
                      Row(
                        children: [
                          Container(
                            width: SizeConfig.w(7),
                            height: SizeConfig.w(7),
                            decoration: const BoxDecoration(
                              color: Color(0xFF43A047),
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: SizeConfig.w(5)),
                          Text(
                            loc.technician_available,
                            style: CustomFont.cairoRegular(
                              fontSize: SizeConfig.h(12),
                              color: const Color(0xFF43A047),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: SizeConfig.w(10)),
              if (isBusy)
                SizedBox(
                  width: SizeConfig.w(22),
                  height: SizeConfig.w(22),
                  child: CircularProgressIndicator(
                    strokeWidth: SizeConfig.w(2.5),
                  ),
                )
              else
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: SizeConfig.w(15),
                  color: AppColors.mutedTextColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkerRatingRow extends StatelessWidget {
  final double rate;

  const _WorkerRatingRow({required this.rate});

  @override
  Widget build(BuildContext context) {
    final filled = rate.floor();
    final hasHalf = (rate - filled) >= 0.5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 1; i <= 5; i++)
          Icon(
            i <= filled
                ? Icons.star_rounded
                : (i == filled + 1 && hasHalf)
                ? Icons.star_half_rounded
                : Icons.star_outline_rounded,
            color: const Color(0xFFFFC107),
            size: SizeConfig.w(14),
          ),
        SizedBox(width: SizeConfig.w(4)),
        Text(
          rate.toStringAsFixed(1),
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(12),
            color: AppColors.mutedTextColor,
          ),
        ),
      ],
    );
  }
}

class _WorkerAvatar extends StatelessWidget {
  final WorkerSummaryEntity worker;

  const _WorkerAvatar({required this.worker});

  @override
  Widget build(BuildContext context) {
    final resolvedUrl = resolveBackendImageUrl(worker.imageUrl);
    final imageProvider = worker.hasImage
        ? appNetworkImageProvider(resolvedUrl)
        : null;

    return CircleAvatar(
      radius: SizeConfig.w(28),
      backgroundColor: AppColors.babyblue,
      backgroundImage: imageProvider,
      child: imageProvider != null
          ? null
          : Text(
              worker.name.trim().isNotEmpty
                  ? worker.name.trim()[0].toUpperCase()
                  : '?',
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(20),
                color: AppColors.primaryColor,
              ),
            ),
    );
  }
}
