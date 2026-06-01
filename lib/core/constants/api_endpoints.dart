class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://appchat.store/api';

  // ── Auth ────────────────────────────────────────────────────────────────────
  static const String register = '$baseUrl/register';
  static const String login = '$baseUrl/login';
  static const String verifyOtp = '$baseUrl/code/verify';
  static const String resendOtp = '$baseUrl/code/resend';
  static const String notification = '$baseUrl/notifications';
  // ── Home ────────────────────────────────────────────────────────────────────
  static const String homeBanner = '$baseUrl/home/banner';
  static const String userProfile = '$baseUrl/user/profile';
  static const String orders = '$baseUrl/orders';
  static const String homeData = '$baseUrl/home';
  // ── Profile ─────────────────────────────────────────────────────────────────
  static const String profileShow = '$baseUrl/profile/show';
  static const String profileUpdate = '$baseUrl/profile/update';
  static const String profileDelete = '$baseUrl/profile/delete';
  static const String changePhone = '$baseUrl/change/phone';
  static const String confirmChangePhone = '$baseUrl/confirm/change/phone';
  static const String review = '$baseUrl/review';
  // ── Orders ──────────────────────────────────────────────────────────────────
  static const String createOrder = '$baseUrl/create/order';
  static String orderById(int id) => '$baseUrl/order/$id';
  static String cancelOrder(int id) => '$baseUrl/order/$id';
  static const String ordersList = '$baseUrl/orders';
  // ── Elevators ───────────────────────────────────────────────────────────────
  static const String elevatorList = '$baseUrl/elevators/user';
  static const String createElevator = '$baseUrl/elevator/user';
  static String elevatorById(int id) => '$baseUrl/elevator/user/$id';
  static String updateElevatoruser(int id) => '$baseUrl/elevator/user/$id';
  // ── Service Request ─────────────────────────────────────────────────────────
  static const String submitServiceRequest = '$baseUrl/create/order';
  // ── Technician ──────────────────────────────────────────────────────────────
  static const String technicianOrders = '$baseUrl/technician/orders';
  static String technicianOrderById(int id) => '$baseUrl/technician/order/$id';
  static const String technicianChangeStatus =
      '$baseUrl/technician/order/change-status';
  // ── Manager ─────────────────────────────────────────────────────────────────
  static const String managerOrders = '$baseUrl/manager/orders';
  static const String managerActiveOrders = '$baseUrl/manager/active-orders';
  static String managerOrderById(int id) => '$baseUrl/manager/order/$id';
  static String adminAssignTechnician(int orderId) =>
      '$baseUrl/orders/$orderId/assign-technician';
  static const String adminTechnicianList = '$baseUrl/technician/list';
  static const String adminOrders = '$baseUrl/manager/orders';
  static String adminOrderById(int id) => '$baseUrl/admin/orders/$id';
  static String adminAcceptOrder(int orderId) =>
      '$baseUrl/admin/orders/$orderId/accept';
  static String adminRejectOrder(int orderId) =>
      '$baseUrl/admin/orders/$orderId/reject';
  // ── Settings ─────────────────────────────────────────────────────────────────
  static const String controlNotification = '$baseUrl/control-notification';
  static const String terms = '$baseUrl/terms';
  static const String policy = '$baseUrl/policy';
  static const String support = '$baseUrl/support';
}
