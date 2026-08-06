part of 'sign_up_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class NameChanged extends RegisterEvent {
  final String name;
  const NameChanged(this.name);
}

class PhoneChanged extends RegisterEvent {
  final String phone;
  const PhoneChanged(this.phone);
}

class GovernorateChanged extends RegisterEvent {
  final String? governorate;
  const GovernorateChanged(this.governorate);
}

class CheckboxToggled extends RegisterEvent {
  final bool isChecked;
  const CheckboxToggled(this.isChecked);
}
