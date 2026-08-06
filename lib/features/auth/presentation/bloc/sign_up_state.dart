part of 'sign_up_bloc.dart';

class RegisterState extends Equatable {
  final String name;
  final String phone;
  final String? selectedGovernorate;
  final bool isChecked;
  final bool isNameValid;
  final bool isPhoneValid;
  final bool isFormValid;

  const RegisterState({
    this.name = '',
    this.phone = '',
    this.selectedGovernorate,
    this.isChecked = false,
    this.isNameValid = false,
    this.isPhoneValid = false,
    this.isFormValid = false,
  });

  RegisterState copyWith({
    String? name,
    String? phone,
    String? selectedGovernorate,
    bool? isChecked,
    bool? isNameValid,
    bool? isPhoneValid,
    bool? isFormValid,
  }) {
    return RegisterState(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      selectedGovernorate: selectedGovernorate ?? this.selectedGovernorate,
      isChecked: isChecked ?? this.isChecked,
      isNameValid: isNameValid ?? this.isNameValid,
      isPhoneValid: isPhoneValid ?? this.isPhoneValid,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }

  @override
  List<Object?> get props => [
        name,
        phone,
        selectedGovernorate,
        isChecked,
        isNameValid,
        isPhoneValid,
        isFormValid,
      ];
}
