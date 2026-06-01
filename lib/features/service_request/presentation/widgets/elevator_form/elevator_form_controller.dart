import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/services/places_service.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/create_elevator_params.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
import 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_number_sanitizer.dart';
import 'package:flutter/material.dart';

class ElevatorFormController extends ChangeNotifier {
  ElevatorFormController({PlacesService? places})
    : _places = places ?? PlacesService();

  final PlacesService _places;

  late final List<TextEditingController> elevatorNumberControllers = [
    _buildElevatorNumberController(),
  ];
  final nameController = TextEditingController();
  final districtController = TextEditingController();
  final elevatorTypeController = TextEditingController();
  final responsiblePersonController = TextEditingController();
  final responsiblePhoneController = TextEditingController();

  UserCity? selectedCity;
  String address = '';
  double lat = 0.0;
  double lng = 0.0;
  String? responsiblePhoneComplete;

  void seed(ElevatorEntity? elevator, String? initialCity) {
    _seedElevatorNumbers(elevator?.elevatorNumbers);
    nameController.text = elevator?.elevatorname ?? '';
    districtController.text = elevator?.district ?? '';
    elevatorTypeController.text = elevator?.elevatorType ?? '';
    responsiblePersonController.text = elevator?.officialName ?? '';
    responsiblePhoneController.text = elevator?.officialNumber ?? '';
    responsiblePhoneComplete = elevator?.officialNumber;
    address = elevator?.address ?? '';
    lat = elevator?.lat ?? 0.0;
    lng = elevator?.lng ?? 0.0;

    selectedCity = UserCity.tryFromApi(elevator?.city ?? initialCity);
  }

  bool get canAddElevatorNumberField =>
      elevatorNumberControllers.last.text.trim().isNotEmpty;

  bool get hasMultipleElevatorNumberFields =>
      elevatorNumberControllers.length > 1;

  void addElevatorNumberField([String initialValue = '']) {
    if (!canAddElevatorNumberField) return;
    elevatorNumberControllers.add(_buildElevatorNumberController(initialValue));
    notifyListeners();
  }

  void removeElevatorNumberField(int index) {
    if (index < 0 || index >= elevatorNumberControllers.length) return;
    if (elevatorNumberControllers.length == 1) {
      elevatorNumberControllers.first.clear();
      return;
    }

    final controller = elevatorNumberControllers.removeAt(index);
    _disposeElevatorNumberController(controller);
    notifyListeners();
  }

  void updateCity(UserCity? city) {
    selectedCity = city;
    notifyListeners();
  }

  void updateLocation(double newLat, double newLng, String newAddress) {
    lat = newLat;
    lng = newLng;
    if (newAddress.isNotEmpty) {
      address = newAddress;
      notifyListeners();
    }
  }

  void updatePhone(String? complete) {
    responsiblePhoneComplete = complete;
  }

  /// Returns true when coordinates are ready.
  /// Falls back to geocoding [address] if lat/lng are still zero.
  Future<bool> resolveCoordinates() async {
    if (MapCoordinateUtils.hasUsableCoordinates(lat, lng)) return true;
    if (address.isEmpty) return false;
    final result = await _places.geocodeAddress(address);
    if (result != null) {
      lat = result.lat;
      lng = result.lng;
      return true;
    }
    return false;
  }

  CreateElevatorParams buildParams() {
    assert(selectedCity != null, 'buildParams called before city is selected');
    return CreateElevatorParams(
      city: selectedCity!.apiValue,
      elevatorNumber: elevatorNumbersValue,
      elevatorname: _nullIfEmpty(nameController.text.trim()),
      district: _nullIfEmpty(districtController.text.trim()),
      elevatorType: _nullIfEmpty(elevatorTypeController.text.trim()),
      address: address,
      officialName: _nullIfEmpty(responsiblePersonController.text.trim()),
      officialNumber: PhoneFormatter.normalize(responsiblePhoneComplete),
      lat: lat,
      lng: lng,
    );
  }

  String get elevatorNumbersValue => elevatorNumberControllers
      .map((controller) => controller.text.trim())
      .where((value) => value.isNotEmpty)
      .join(', ');

  void _seedElevatorNumbers(List<String>? values) {
    for (final controller in elevatorNumberControllers) {
      _disposeElevatorNumberController(controller);
    }
    elevatorNumberControllers.clear();

    final normalizedValues =
        values?.expand(_splitElevatorNumbers).toList(growable: false) ??
        const <String>[];
    if (normalizedValues.isEmpty) {
      elevatorNumberControllers.add(_buildElevatorNumberController());
      return;
    }

    for (final value in normalizedValues) {
      elevatorNumberControllers.add(_buildElevatorNumberController(value));
    }
  }

  TextEditingController _buildElevatorNumberController([
    String initialValue = '',
  ]) {
    final controller = TextEditingController(text: initialValue);
    controller.addListener(notifyListeners);
    return controller;
  }

  void _disposeElevatorNumberController(TextEditingController controller) {
    controller.removeListener(notifyListeners);
    controller.dispose();
  }

  List<String> _splitElevatorNumbers(String? rawValue) {
    return ElevatorNumberSanitizer.fromRaw(rawValue);
  }

  String? _nullIfEmpty(String v) => v.isEmpty ? null : v;

  @override
  void dispose() {
    for (final controller in elevatorNumberControllers) {
      _disposeElevatorNumberController(controller);
    }
    nameController.dispose();
    districtController.dispose();
    elevatorTypeController.dispose();
    responsiblePersonController.dispose();
    responsiblePhoneController.dispose();
    super.dispose();
  }
}
