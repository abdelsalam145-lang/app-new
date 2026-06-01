class ServiceRequestParams {
  final int categoryId;
  final String contactName;
  final String contactPhone;
  final int elevatorId;
  final String? elevatorNumber;
  final String description;
  final String? notes;

  const ServiceRequestParams({
    required this.categoryId,
    required this.contactName,
    required this.contactPhone,
    required this.elevatorId,
    this.elevatorNumber,
    required this.description,
    this.notes,
  });
}
