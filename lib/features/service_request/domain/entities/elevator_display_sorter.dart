import 'elevator_entity.dart';

final class ElevatorDisplaySorter {
  const ElevatorDisplaySorter._();

  static List<ElevatorEntity> sort(Iterable<ElevatorEntity> elevators) {
    final sorted = List<ElevatorEntity>.from(elevators);
    sorted.sort(_compare);
    return List<ElevatorEntity>.unmodifiable(sorted);
  }

  static int _compare(ElevatorEntity a, ElevatorEntity b) {
    final maintenanceCompare = _compareBoolDesc(
      a.hasActiveElevator,
      b.hasActiveElevator,
    );
    if (maintenanceCompare != 0) return maintenanceCompare;

    final inactiveCompare = _compareBoolDesc(!a.isActive, !b.isActive);
    if (inactiveCompare != 0) return inactiveCompare;

    return (b.id ?? -1).compareTo(a.id ?? -1);
  }

  static int _compareBoolDesc(bool a, bool b) {
    if (a == b) return 0;
    return a ? -1 : 1;
  }
}
