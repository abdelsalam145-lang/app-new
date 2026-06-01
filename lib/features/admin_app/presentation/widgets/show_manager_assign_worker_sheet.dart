import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

Future<void> showManagerAssignWorkerBottomSheet({
  required BuildContext context,
  required Future<List<WorkerSummaryEntity>> Function() loadWorkers,
  required ValueChanged<WorkerSummaryEntity> onSelectWorker,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _AdminAssignWorkerSheet(
      loadWorkers: loadWorkers,
      onSelectWorker: onSelectWorker,
    ),
  );
}

class _AdminAssignWorkerSheet extends StatefulWidget {
  final Future<List<WorkerSummaryEntity>> Function() loadWorkers;
  final ValueChanged<WorkerSummaryEntity> onSelectWorker;

  const _AdminAssignWorkerSheet({
    required this.loadWorkers,
    required this.onSelectWorker,
  });

  @override
  State<_AdminAssignWorkerSheet> createState() =>
      _AdminAssignWorkerSheetState();
}

class _AdminAssignWorkerSheetState extends State<_AdminAssignWorkerSheet> {
  late Future<List<WorkerSummaryEntity>> _workersFuture;

  String _readableMessage(Object? error) {
    if (error is AppException && error.message.isNotEmpty) {
      return error.message;
    }
    return AppErrorMessages.resolve(AppErrorMessageKey.managerTechniciansLoad);
  }

  @override
  void initState() {
    super.initState();
    _workersFuture = widget.loadWorkers();
  }

  void _reload() {
    setState(() {
      _workersFuture = widget.loadWorkers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      constraints: BoxConstraints(maxHeight: SizeConfig.h(560)),
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(20),
        SizeConfig.h(24),
        SizeConfig.w(20),
        SizeConfig.h(24) + bottomInset,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(SizeConfig.w(24)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: SizeConfig.w(40),
              height: SizeConfig.h(4),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(SizeConfig.w(2)),
              ),
            ),
          ),
          SizedBox(height: SizeConfig.h(20)),
          Text(
            loc.manager_assign_technician,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(18),
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          Flexible(
            child: FutureBuilder<List<WorkerSummaryEntity>>(
              future: _workersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return SomethingWentWrong(
                    message: _readableMessage(snapshot.error),
                    onRetry: _reload,
                  );
                }

                final workers = snapshot.data ?? const <WorkerSummaryEntity>[];
                if (workers.isEmpty) {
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
                  shrinkWrap: true,
                  itemCount: workers.length,
                  separatorBuilder: (_, _) =>
                      SizedBox(height: SizeConfig.h(12)),
                  itemBuilder: (context, index) {
                    final worker = workers[index];
                    return _WorkerOptionTile(
                      worker: worker,
                      assignLabel: loc.manager_assign_technician,
                      phoneLabel: loc.phone_number,
                      cityLabel: loc.city,
                      technicianIdLabel: loc.manager_technician_id_label,
                      onAssign: () {
                        Navigator.of(context).pop();
                        widget.onSelectWorker(worker);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkerOptionTile extends StatelessWidget {
  final WorkerSummaryEntity worker;
  final String assignLabel;
  final String phoneLabel;
  final String cityLabel;
  final String technicianIdLabel;
  final VoidCallback onAssign;

  const _WorkerOptionTile({
    required this.worker,
    required this.assignLabel,
    required this.phoneLabel,
    required this.cityLabel,
    required this.technicianIdLabel,
    required this.onAssign,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.w(14)),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cardBorderColor),
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
      ),
      child: Row(
        children: [
          _WorkerAvatar(worker: worker),
          SizedBox(width: SizeConfig.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  worker.name,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(15),
                    color: AppColors.onSurfaceColor,
                  ),
                ),
                SizedBox(height: SizeConfig.h(4)),
                Text(
                  '$technicianIdLabel: #${worker.id}',
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(12),
                    color: AppColors.mutedTextColor,
                  ),
                ),
                if (worker.phone.isNotEmpty) ...[
                  SizedBox(height: SizeConfig.h(2)),
                  Text(
                    '$phoneLabel: ${worker.phone}',
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(12),
                      color: AppColors.mutedTextColor,
                    ),
                  ),
                ],
                if (worker.city.isNotEmpty) ...[
                  SizedBox(height: SizeConfig.h(2)),
                  Text(
                    '$cityLabel: ${worker.city}',
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(12),
                      color: AppColors.mutedTextColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: SizeConfig.w(12)),
          ElevatedButton(
            onPressed: onAssign,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              elevation: 0,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(14),
                vertical: SizeConfig.h(10),
              ),
              shape: AppButtonStyles.roundedShape(),
            ),
            child: Text(
              assignLabel,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(12),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkerAvatar extends StatelessWidget {
  final WorkerSummaryEntity worker;

  const _WorkerAvatar({required this.worker});

  @override
  Widget build(BuildContext context) {
    final resolvedImageUrl = resolveBackendImageUrl(worker.imageUrl);
    final imageProvider = worker.hasImage
        ? appNetworkImageProvider(resolvedImageUrl)
        : null;

    return CircleAvatar(
      radius: SizeConfig.w(24),
      backgroundColor: AppColors.babyblue,
      backgroundImage: imageProvider,
      child: imageProvider != null
          ? null
          : Icon(
              Icons.person_rounded,
              size: SizeConfig.w(24),
              color: AppColors.primaryColor,
            ),
    );
  }
}
