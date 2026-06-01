import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';

enum AppErrorMessageKey {
  generic,
  timeout,
  connection,
  emptyResponse,
  invalidResponse,
  homeLoad,
  profileLoad,
  profileUpdate,
  profileDelete,
  phoneCodeSend,
  phoneCodeConfirm,
  authRegister,
  authLoginCode,
  authVerifyCode,
  authResendCode,
  elevatorsLoad,
  elevatorCreate,
  elevatorUpdate,
  serviceRequestSubmit,
  orderDetailsLoad,
  technicianOrdersLoad,
  technicianStatusUpdate,
  managerOrdersLoad,
  managerTechniciansLoad,
  managerAssignTechnician,
  managerAcceptOrder,
  managerRejectOrder,
  locationResolve,
  locationCurrent,
  pickLocationOnMap,
  orderCancel,
  orderReviewSubmit,
  orderReviewSubmitted,
  settingsContentLoad,
  notificationToggle,
}

final class AppErrorMessages {
  AppErrorMessages._();

  static AppLocalizations get _loc {
    final languageCode = DioClient.currentLanguageCode;
    final locale =
        AppLocalizations.supportedLocales.any(
          (item) => item.languageCode == languageCode,
        )
        ? Locale(languageCode)
        : const Locale('en');
    return lookupAppLocalizations(locale);
  }

  static String resolve(AppErrorMessageKey key) {
    final loc = _loc;
    return switch (key) {
      AppErrorMessageKey.generic => loc.error_generic_message,
      AppErrorMessageKey.timeout => loc.error_connection_timeout,
      AppErrorMessageKey.connection => loc.error_server_unreachable,
      AppErrorMessageKey.emptyResponse => loc.error_empty_response,
      AppErrorMessageKey.invalidResponse => loc.error_invalid_response,
      AppErrorMessageKey.homeLoad => loc.error_home_load_message,
      AppErrorMessageKey.profileLoad => loc.error_profile_load_message,
      AppErrorMessageKey.profileUpdate => loc.error_profile_update_message,
      AppErrorMessageKey.profileDelete => loc.error_profile_delete_message,
      AppErrorMessageKey.phoneCodeSend => loc.error_phone_code_send_message,
      AppErrorMessageKey.phoneCodeConfirm =>
        loc.error_phone_code_confirm_message,
      AppErrorMessageKey.authRegister => loc.error_auth_register_message,
      AppErrorMessageKey.authLoginCode => loc.error_auth_login_message,
      AppErrorMessageKey.authVerifyCode => loc.error_auth_verify_message,
      AppErrorMessageKey.authResendCode => loc.error_auth_resend_message,
      AppErrorMessageKey.elevatorsLoad => loc.error_elevators_load_message,
      AppErrorMessageKey.elevatorCreate => loc.error_elevator_create_message,
      AppErrorMessageKey.elevatorUpdate => loc.error_elevator_update_message,
      AppErrorMessageKey.serviceRequestSubmit =>
        loc.error_service_request_submit_message,
      AppErrorMessageKey.orderDetailsLoad =>
        loc.error_order_details_load_message,
      AppErrorMessageKey.technicianOrdersLoad =>
        loc.error_technician_orders_load_message,
      AppErrorMessageKey.technicianStatusUpdate =>
        loc.error_technician_status_update_message,
      AppErrorMessageKey.managerOrdersLoad =>
        loc.error_manager_orders_load_message,
      AppErrorMessageKey.managerTechniciansLoad =>
        loc.error_manager_technicians_load_message,
      AppErrorMessageKey.managerAssignTechnician =>
        loc.error_manager_assign_technician_message,
      AppErrorMessageKey.managerAcceptOrder =>
        loc.error_manager_accept_order_message,
      AppErrorMessageKey.managerRejectOrder =>
        loc.error_manager_reject_order_message,
      AppErrorMessageKey.locationResolve => loc.error_location_resolve_message,
      AppErrorMessageKey.locationCurrent => loc.error_location_current_message,
      AppErrorMessageKey.pickLocationOnMap => loc.error_pick_location_on_map,
      AppErrorMessageKey.orderCancel => loc.error_order_cancel_message,
      AppErrorMessageKey.orderReviewSubmit =>
        loc.error_order_review_submit_message,
      AppErrorMessageKey.orderReviewSubmitted =>
        loc.order_review_submitted_successfully,
      AppErrorMessageKey.settingsContentLoad =>
        loc.error_settings_content_load_message,
      AppErrorMessageKey.notificationToggle =>
        loc.error_notification_toggle_message,
    };
  }
}
