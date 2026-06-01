import 'package:equatable/equatable.dart';

class SupportInfo extends Equatable {
  final String message;
  final List<String> numbers;

  const SupportInfo({required this.message, required this.numbers});

  @override
  List<Object?> get props => [message, numbers];
}
