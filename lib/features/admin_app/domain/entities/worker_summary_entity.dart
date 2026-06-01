class WorkerSummaryEntity {
  final int id;
  final String name;
  final String phone;
  final String city;
  final String? imageUrl;
  final bool isAvailable;
  final int activeTaskCount;
  final double? averageRate;

  const WorkerSummaryEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.city,
    required this.imageUrl,
    required this.isAvailable,
    required this.activeTaskCount,
    this.averageRate,
  });

  bool get hasImage => imageUrl?.trim().isNotEmpty ?? false;
}
