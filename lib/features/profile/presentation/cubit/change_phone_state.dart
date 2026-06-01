import 'package:equatable/equatable.dart';

class ChangePhoneState extends Equatable {
  final bool isSendingCode;
  final bool isConfirming;

  const ChangePhoneState({
    this.isSendingCode = false,
    this.isConfirming = false,
  });

  const ChangePhoneState.initial() : this();

  ChangePhoneState copyWith({bool? isSendingCode, bool? isConfirming}) {
    return ChangePhoneState(
      isSendingCode: isSendingCode ?? this.isSendingCode,
      isConfirming: isConfirming ?? this.isConfirming,
    );
  }

  @override
  List<Object?> get props => [isSendingCode, isConfirming];
}

sealed class ChangePhoneEffect {
  const ChangePhoneEffect();
}

class ChangePhoneCodeSent extends ChangePhoneEffect {
  const ChangePhoneCodeSent();
}

class ChangePhoneConfirmed extends ChangePhoneEffect {
  const ChangePhoneConfirmed();
}

class ChangePhoneFailed extends ChangePhoneEffect {
  final String message;

  const ChangePhoneFailed(this.message);
}
