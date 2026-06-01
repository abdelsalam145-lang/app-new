import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet_models.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/utils/order_details_display_text.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/execution_photos_section.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_elevator_section.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_notes_panel.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_outcome_messages_section.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_overview_section.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_review_section.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsContent extends StatelessWidget {
  final OrderDetailsEntity order;
  final bool showStatusStepper;
  final bool showOutcomeMessages;
  final bool showRejectionReason;
  final bool showExecutionPhotos;
  final bool showUserInfoOnElevatorTap;
  final bool showTechnicianInfo;
  final bool showManagerInfo;
  final bool allowElevatorNumberSelection;
  final Future<void> Function()? onRefresh;
  final Widget? cancelButton;
  final bool showReviewSection;
  final OrderReviewEntity? review;
  final String? reviewSummaryTitle;
  final Future<bool> Function(int rate, String comment)? onSubmitReview;
  final String Function(OrderDetailsStatus status, AppLocalizations loc)?
  statusLabelBuilder;

  const OrderDetailsContent({
    super.key,
    required this.order,
    this.showStatusStepper = true,
    this.showOutcomeMessages = false,
    this.showRejectionReason = true,
    this.showExecutionPhotos = false,
    this.showUserInfoOnElevatorTap = false,
    this.showTechnicianInfo = true,
    this.showManagerInfo = false,
    this.allowElevatorNumberSelection = false,
    this.onRefresh,
    this.cancelButton,
    this.showReviewSection = false,
    this.review,
    this.reviewSummaryTitle,
    this.onSubmitReview,
    this.statusLabelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final sectionSpacing = SizeConfig.h(12);
    final mappedElevator = _mapToElevatorEntity(order);

    final scrollView = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.w(20),
            SizeConfig.h(12),
            SizeConfig.w(20),
            SizeConfig.h(28),
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              OrderDetailsOverviewSection(
                order: order,
                showStatusStepper: showStatusStepper,
                showTechnicianInfo: showTechnicianInfo,
                showManagerInfo: showManagerInfo,
                statusLabelBuilder: statusLabelBuilder,
              ),
              SizedBox(height: sectionSpacing),
              Divider(color: Colors.grey.shade200, height: 1),
              SizedBox(height: sectionSpacing),
              OrderDetailsElevatorSection(
                elevator: mappedElevator,
                allowElevatorNumberSelection: allowElevatorNumberSelection,
                selectedNumber: _selectedElevatorNumber,
                showUserInfoOnElevatorTap: showUserInfoOnElevatorTap,
                onTap: () => _showClientInfo(context),
              ),
              SizedBox(height: sectionSpacing),
              Divider(color: Colors.grey.shade200, height: 1),
              SizedBox(height: sectionSpacing),
              OrderDetailsNotesPanel(
                notes: _trimmedOrNull(order.note),
                description: _trimmedOrNull(order.desc),
                report: _trimmedOrNull(order.report),
              ),
              if (_shouldShowOutcomeMessages) ...[
                SizedBox(height: sectionSpacing),
                OrderDetailsOutcomeMessagesSection(
                  order: order,
                  showRejectionReason: showRejectionReason,
                ),
              ],
              if (showExecutionPhotos &&
                  ExecutionPhotosSection.hasVisibleMedia(
                    beforeMedia: order.beforeMedia,
                    afterMedia: order.afterMedia,
                  )) ...[
                SizedBox(height: sectionSpacing),
                Divider(color: Colors.grey.shade200, height: 1),
                SizedBox(height: sectionSpacing),
                ExecutionPhotosSection(
                  beforeMedia: order.beforeMedia,
                  afterMedia: order.afterMedia,
                ),
              ],
              if (_shouldShowReviewSection) ...[
                SizedBox(height: sectionSpacing),
                OrderDetailsReviewSection(
                  review: review,
                  reviewSummaryTitle: reviewSummaryTitle,
                  onSubmitReview: onSubmitReview,
                ),
              ],
              if (cancelButton != null) ...[
                SizedBox(height: sectionSpacing),
                cancelButton!,
              ],
            ]),
          ),
        ),
      ],
    );

    if (onRefresh == null) return scrollView;

    return RefreshIndicator(onRefresh: onRefresh!, child: scrollView);
  }

  bool get _shouldShowOutcomeMessages =>
      showOutcomeMessages &&
      ((showRejectionReason && _hasText(order.reasonRejected)) ||
          _hasText(order.reasonNotComplete) ||
          _hasText(order.reasonCancelled) ||
          _hasText(order.spareParts));

  bool get _shouldShowReviewSection =>
      showReviewSection &&
      order.status == OrderDetailsStatus.complete &&
      (onSubmitReview != null || order.hasReview);

  String? get _selectedElevatorNumber {
    final orderLevel = order.selectedElevatorNumber?.trim() ?? '';
    if (orderLevel.isNotEmpty) return orderLevel;
    for (final number in order.elevator.elevatorNumbers) {
      final trimmed = number.trim();
      if (trimmed.isNotEmpty) return trimmed;
    }
    return null;
  }

  ElevatorEntity _mapToElevatorEntity(OrderDetailsEntity order) {
    final address = _firstAvailableAddress([
      order.elevator.address,
      order.elevator.location,
      order.user.address,
    ]);
    final city = _firstAvailableText([order.elevator.city, order.user.city]);
    final hasCoordinates = MapCoordinateUtils.hasUsableCoordinates(
      order.elevator.lat,
      order.elevator.lng,
    );

    return ElevatorEntity(
      id: order.elevator.id,
      elevatorNumbers: order.elevator.elevatorNumbers,
      elevatorname: order.elevator.name,
      district: order.elevator.district,
      elevatorType: orderDetailsDisplayElevatorType(
        order.elevator.elevatorType,
      ),
      address: address,
      lat: hasCoordinates ? order.elevator.lat! : 0,
      lng: hasCoordinates ? order.elevator.lng! : 0,
      officialNumber: order.elevator.officialNumber,
      officialName: order.elevator.officialName,
      city: city.isEmpty ? null : city,
      isSubscribed: (order.elevator.isSubscribed ?? 0) == 1,
      isActive: (order.elevator.isActive ?? 0) == 1,
      hasActiveElevator: (order.elevator.hasActiveElevator ?? 0) == 1,
      paymentPlan: order.elevator.paymentPlan,
      startDate: order.elevator.startDate,
      endDate: order.elevator.endDate,
    );
  }

  String _firstAvailableAddress(Iterable<String?> values) {
    for (final value in values) {
      final normalized = MapCoordinateUtils.normalizedAddress(value);
      if (normalized != null) {
        return normalized;
      }
    }
    return '';
  }

  String _firstAvailableText(Iterable<String?> values) {
    for (final value in values) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isNotEmpty) return trimmed;
    }
    return '';
  }

  String? _trimmedOrNull(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;

  void _showClientInfo(BuildContext context) {
    final user = order.user;
    final elevator = _mapToElevatorEntity(order);
    CustomerInfoBottomSheet.show(
      context,
      name: user.name ?? '-',
      phone: user.phone,
      secondaryPhone: user.secondaryPhone,
      city: user.city,
      address: _trimmedOrNull(user.address),
      elevatorDetails: CustomerElevatorDetails(
        elevatorNumbers: elevator.elevatorNumbers,
        name: elevator.resolvedName,
        type: elevator.elevatorType,
        city: elevator.city,
        district: elevator.district,
        responsiblePerson: elevator.officialName,
        responsiblePhone: elevator.officialNumber,
        address: elevator.address,
        lat: MapCoordinateUtils.hasUsableCoordinates(elevator.lat, elevator.lng)
            ? elevator.lat
            : null,
        lng: MapCoordinateUtils.hasUsableCoordinates(elevator.lat, elevator.lng)
            ? elevator.lng
            : null,
        paymentPlan: elevator.paymentPlan,
        subscriptionStart: elevator.startDate,
        subscriptionEnd: elevator.endDate,
        isSubscribed: elevator.isSubscribed,
      ),
    );
  }
}
