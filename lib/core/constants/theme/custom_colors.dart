import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF214493);
  static const Color secondaryColor = Color(0xFFd4dbe5);
  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color errorColor = Color(0xFFEA2A33);
  static const Color onPrimaryColor = Color(0xFFFFFFFF);
  static const Color onSecondaryColor = Color(0xFF000000);
  static const Color onBackgroundColor = Color(0xFF000000);
  static const Color onSurfaceColor = Color(0xFF000000);
  static const Color onErrorColor = Color(0xFFFFFFFF);
  static const Color dangerColor = Color(0xFFEA2A33);
  static const Color successColor = Color(0xFF2E7D32);
  static const Color mutedTextColor = Color(0xFF757575);
  static const Color cardBorderColor = Color(0xFFE8E8E8);
  static const Color dividerColor = Color(0xFFEEEEEE);
  static const Color statusPendingBg = Color(0xFFFFF3E0);
  static const Color statusPending = Color(0xFFFF8800);
  static const Color statusAssignedBg = Color(0xFFF3E5F5);
  static const Color statusAssigned = Color(0xFF9C27B0);
  static const Color statusAcceptedBg = Color(0xFFE0F2F1);
  static const Color statusAccepted = Color(0xFF009688);
  static const Color statusArrivedBg = Color(0xFFFCE7F3);
  static const Color statusArrived = Color(0xFFBE185D);
  static const Color statusInProgressBg = Color(0xFFE3F2FD);
  static const Color statusInProgress = primaryColor;
  static const Color statusCompleteBg = Color(0xFFE8F5E9);
  static const Color statusComplete = Color(0xFF2E7D32);
  static const Color statusNotCompleteBg = Color(0xFFF1F2F4);
  static const Color statusNotComplete = Color(0xFF535E74);
  static const Color statusNeedSparePartsBg = Color(0xFFFFF7E6);
  static const Color statusNeedSpareParts = Color(0xFFB7791F);
  static const Color statusRejectedBg = Color(0xFFFFEBEE);
  static const Color statusRejected = Color(0xFFEA2A33);
  static const Color statusCancelledBg = Color(0xFFF1F5F9);
  static const Color statusCancelled = Color(0xFF64748B);
  static const Color statusReminderBg = Color(0xFFE0F7FA);
  static const Color statusReminder = Color(0xFF0097A7);
  static const Color babyblue = Color(0xFFE7F0FF);
  static Gradient get primaryGradient => LinearGradient(
    colors: [Color(0xFFE6EFFE), Color(0xFFFFFFFF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.2, 0.6],
  );
  static Gradient get ternaryGradient => LinearGradient(
    colors: [Color(0xFFE6EFFE), Color(0xFFFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.2, 0.6],
  );

  static Gradient get secondaryGradient => LinearGradient(
    colors: [Color(0xFF005DAF), Color(0xFFFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.2, 0.6],
  );
}
