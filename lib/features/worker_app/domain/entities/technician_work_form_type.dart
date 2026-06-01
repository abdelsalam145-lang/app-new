enum TechnicianWorkFormType {
  startWork('start_work'),
  endWork('end_work'),
  workflow('workflow');

  const TechnicianWorkFormType(this.storageKey);

  final String storageKey;

  static TechnicianWorkFormType fromStorageKey(String? value) {
    return TechnicianWorkFormType.values.firstWhere(
      (type) => type.storageKey == value,
      orElse: () => TechnicianWorkFormType.startWork,
    );
  }
}
