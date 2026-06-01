enum UserCity {
  makkah,
  jeddah;

  String get apiValue {
    switch (this) {
      case UserCity.makkah:
        return 'Makkah';
      case UserCity.jeddah:
        return 'Jeddah';
    }
  }

  static UserCity fromApi(String value) {
    return UserCity.values.firstWhere(
      (e) => e.apiValue.toLowerCase() == value.toLowerCase(),
      orElse: () => UserCity.makkah,
    );
  }

  static UserCity? tryFromApi(String? value) {
    final normalized = value?.trim() ?? '';
    if (normalized.isEmpty) return null;
    return fromApi(normalized);
  }
}
