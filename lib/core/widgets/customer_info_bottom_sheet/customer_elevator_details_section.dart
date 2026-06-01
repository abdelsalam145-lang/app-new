import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_bottom_sheet_actions.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_text_utils.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_tile.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

class CustomerElevatorDetailsSection extends StatelessWidget {
  final CustomerElevatorDetails details;
  final String elevatorNumberLabel;
  final String elevatorNameLabel;
  final String elevatorTypeLabel;
  final String cityLabel;
  final String districtLabel;
  final String responsiblePersonLabel;
  final String responsiblePhoneLabel;
  final String locationLabel;
  final String openInMapsLabel;
  final String paymentPlanLabel;
  final String subscriptionStartLabel;
  final String subscriptionEndLabel;
  final String subscribedLabel;

  const CustomerElevatorDetailsSection({
    super.key,
    required this.details,
    required this.elevatorNumberLabel,
    required this.elevatorNameLabel,
    required this.elevatorTypeLabel,
    required this.cityLabel,
    required this.districtLabel,
    required this.responsiblePersonLabel,
    required this.responsiblePhoneLabel,
    required this.locationLabel,
    required this.openInMapsLabel,
    required this.paymentPlanLabel,
    required this.subscriptionStartLabel,
    required this.subscriptionEndLabel,
    required this.subscribedLabel,
  });

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final displayAddress = MapCoordinateUtils.normalizedAddress(
      details.address,
    );
    final children = <Widget>[];

    void addTile(Widget tile) {
      if (children.isNotEmpty) {
        children.add(SizedBox(height: SizeConfig.h(10)));
      }
      children.add(tile);
    }

    if (details.elevatorNumbers.isNotEmpty) {
      addTile(
        CustomerInfoNumberTile(
          icon: Icons.pin_outlined,
          label: elevatorNumberLabel,
          value: details.elevatorNumbersLabel,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.name)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.badge_outlined,
          label: elevatorNameLabel,
          value: details.name!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.type)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.elevator_outlined,
          label: elevatorTypeLabel,
          value: details.type!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.city)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.location_city_rounded,
          label: cityLabel,
          value: details.city!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.district)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.map_outlined,
          label: districtLabel,
          value: details.district!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.responsiblePerson)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.person_outline_rounded,
          label: responsiblePersonLabel,
          value: details.responsiblePerson!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.responsiblePhone)) {
      addTile(
        CustomerPhoneTile(
          label: responsiblePhoneLabel,
          value: details.responsiblePhone!,
        ),
      );
    }

    if (CustomerInfoTextUtils.hasText(details.paymentPlan)) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.credit_card_outlined,
          label: paymentPlanLabel,
          value: details.paymentPlan!,
        ),
      );
    }

    if (details.subscriptionStart != null || details.subscriptionEnd != null) {
      addTile(
        _SubscriptionPeriodTile(
          startLabel: subscriptionStartLabel,
          endLabel: subscriptionEndLabel,
          start: details.subscriptionStart,
          end: details.subscriptionEnd,
          locale: locale,
        ),
      );
    }

    if (details.isSubscribed) {
      addTile(_SubscribedBadge(label: subscribedLabel));
    }

    if (details.hasCoordinates) {
      addTile(
        CustomerMapPreviewCard(
          details: details,
          actionLabel: openInMapsLabel,
          previewLabel: locationLabel,
        ),
      );
    }

    if (displayAddress != null) {
      addTile(
        CustomerInfoTextTile(
          icon: Icons.place_rounded,
          label: locationLabel,
          value: displayAddress,
          onTap: details.canOpenInMaps ? _openMap : null,
          trailing: details.canOpenInMaps
              ? [
                  CustomerInfoIconActionButton(
                    icon: Icons.open_in_new_rounded,
                    tooltip: openInMapsLabel,
                    color: AppColors.primaryColor,
                    onTap: _openMap,
                  ),
                ]
              : const <Widget>[],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  Future<void> _openMap() {
    return CustomerInfoBottomSheetActions.openMap(
      lat: details.lat,
      lng: details.lng,
      address: details.address,
    );
  }
}

class _SubscriptionPeriodTile extends StatelessWidget {
  final String startLabel;
  final String endLabel;
  final DateTime? start;
  final DateTime? end;
  final String locale;

  const _SubscriptionPeriodTile({
    required this.startLabel,
    required this.endLabel,
    required this.start,
    required this.end,
    required this.locale,
  });

  String _fmt(DateTime dt) => DateFormat('dd MMM yyyy', locale).format(dt);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (start != null)
          Expanded(
            child: CustomerInfoTextTile(
              icon: Icons.calendar_today_outlined,
              label: startLabel,
              value: _fmt(start!),
            ),
          ),
        if (start != null && end != null) SizedBox(width: SizeConfig.w(10)),
        if (end != null)
          Expanded(
            child: CustomerInfoTextTile(
              icon: Icons.event_outlined,
              label: endLabel,
              value: _fmt(end!),
            ),
          ),
      ],
    );
  }
}

class _SubscribedBadge extends StatelessWidget {
  final String label;
  const _SubscribedBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(12),
        vertical: SizeConfig.h(6),
      ),
      decoration: BoxDecoration(
        color: AppColors.statusComplete.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(SizeConfig.w(10)),
        border: Border.all(
          color: AppColors.statusComplete.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.verified_outlined,
            size: SizeConfig.w(14),
            color: AppColors.statusComplete,
          ),
          SizedBox(width: SizeConfig.w(6)),
          Text(
            label,
            style: TextStyle(
              fontSize: SizeConfig.h(12),
              color: AppColors.statusComplete,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerMapPreviewCard extends StatefulWidget {
  final CustomerElevatorDetails details;
  final String actionLabel;
  final String previewLabel;

  const CustomerMapPreviewCard({
    super.key,
    required this.details,
    required this.actionLabel,
    required this.previewLabel,
  });

  @override
  State<CustomerMapPreviewCard> createState() => _CustomerMapPreviewCardState();
}

class _CustomerMapPreviewCardState extends State<CustomerMapPreviewCard> {
  bool _isMapVisible = false;

  @override
  Widget build(BuildContext context) {
    if (!MapCoordinateUtils.hasUsableCoordinates(
      widget.details.lat,
      widget.details.lng,
    )) {
      return const SizedBox.shrink();
    }

    if (!_isMapVisible) {
      return _CollapsedMapPreview(
        actionLabel: widget.actionLabel,
        previewLabel: widget.previewLabel,
        onOpenMap: _openMap,
        onShowPreview: () => setState(() => _isMapVisible = true),
      );
    }

    final target = LatLng(widget.details.lat!, widget.details.lng!);

    return ClipRRect(
      borderRadius: BorderRadius.circular(SizeConfig.w(16)),
      child: SizedBox(
        height: SizeConfig.h(180),
        child: Stack(
          children: [
            IgnorePointer(
              child: GoogleMap(
                key: ValueKey(
                  'customer_elevator_location_${widget.details.lat}_${widget.details.lng}',
                ),
                initialCameraPosition: CameraPosition(target: target, zoom: 15),
                markers: {
                  Marker(
                    markerId: const MarkerId('customer_elevator_location'),
                    position: target,
                  ),
                },
                myLocationEnabled: false,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
                compassEnabled: false,
                liteModeEnabled:
                    defaultTargetPlatform == TargetPlatform.android,
                zoomGesturesEnabled: false,
                scrollGesturesEnabled: false,
                rotateGesturesEnabled: false,
                tiltGesturesEnabled: false,
              ),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: _openMap),
              ),
            ),
            PositionedDirectional(
              bottom: SizeConfig.h(12),
              end: SizeConfig.w(12),
              child: FilledButton.tonalIcon(
                onPressed: _openMap,
                icon: const Icon(Icons.open_in_new_rounded),
                label: Text(widget.actionLabel),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.w(12),
                    vertical: SizeConfig.h(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openMap() {
    return CustomerInfoBottomSheetActions.openMap(
      lat: widget.details.lat,
      lng: widget.details.lng,
      address: widget.details.address,
    );
  }
}

class _CollapsedMapPreview extends StatelessWidget {
  final String actionLabel;
  final String previewLabel;
  final VoidCallback onShowPreview;
  final Future<void> Function() onOpenMap;

  const _CollapsedMapPreview({
    required this.actionLabel,
    required this.previewLabel,
    required this.onShowPreview,
    required this.onOpenMap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onShowPreview,
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        child: Container(
          height: SizeConfig.h(180),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SizeConfig.w(16)),
            gradient: const LinearGradient(
              colors: [Color(0xFFF5F9FF), Color(0xFFEAF2FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.cardBorderColor),
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: SizeConfig.w(54),
                      height: SizeConfig.w(54),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryColor.withValues(
                              alpha: 0.10,
                            ),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.location_on_rounded,
                        color: AppColors.primaryColor,
                        size: SizeConfig.w(28),
                      ),
                    ),
                    SizedBox(height: SizeConfig.h(10)),
                    Text(
                      previewLabel,
                      style: TextStyle(
                        fontSize: SizeConfig.h(13),
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurfaceColor,
                      ),
                    ),
                  ],
                ),
              ),
              PositionedDirectional(
                bottom: SizeConfig.h(12),
                end: SizeConfig.w(12),
                child: FilledButton.tonalIcon(
                  onPressed: onOpenMap,
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(actionLabel),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primaryColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(12),
                      vertical: SizeConfig.h(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
