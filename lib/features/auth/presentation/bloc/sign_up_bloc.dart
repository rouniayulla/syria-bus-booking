import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const RegisterState()) {
    on<NameChanged>(_onNameChanged);
    on<PhoneChanged>(_onPhoneChanged);
    on<GovernorateChanged>(_onGovernorateChanged);
    on<CheckboxToggled>(_onCheckboxToggled);
  }

  void _onNameChanged(NameChanged event, Emitter<RegisterState> emit) {
    final name = event.name.trim();
    final isValidName = name.isNotEmpty && name.split(' ').length >= 2;
    emit(state.copyWith(name: name, isNameValid: isValidName));
    _validateForm(emit);
  }

  void _onPhoneChanged(PhoneChanged event, Emitter<RegisterState> emit) {
    final phone = event.phone.trim();
    final isValidPhone = phone.length == 9 && RegExp(r'^[0-9]+$').hasMatch(phone);
    emit(state.copyWith(phone: phone, isPhoneValid: isValidPhone));
    _validateForm(emit);
  }

  void _onGovernorateChanged(GovernorateChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(selectedGovernorate: event.governorate));
    _validateForm(emit);
  }

  void _onCheckboxToggled(CheckboxToggled event, Emitter<RegisterState> emit) {
    emit(state.copyWith(isChecked: event.isChecked));
    _validateForm(emit);
  }

  void _validateForm(Emitter<RegisterState> emit) {
    final isFormValid = state.isNameValid &&
        state.isPhoneValid &&
        state.selectedGovernorate != null &&
        state.isChecked;
    emit(state.copyWith(isFormValid: isFormValid));
  }
}
