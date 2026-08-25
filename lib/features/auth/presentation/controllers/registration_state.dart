import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';

class RegistrationState {
  final int currentStep;
  final UserProfileEntity draftProfile;
  final bool isLoading;
  final String? errorMessage;
  final int? directEditStepIndex;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;

  bool get isDirectEditing => directEditStepIndex != null;

  const RegistrationState({
    this.currentStep = 0,
    required this.draftProfile,
    this.isLoading = false,
    this.errorMessage,
    this.directEditStepIndex,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
  });

  RegistrationState copyWith({
    int? currentStep,
    UserProfileEntity? draftProfile,
    bool? isLoading,
    String? errorMessage,
    Object? directEditStepIndex = _sentinel,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
  }) =>
      RegistrationState(
        currentStep: currentStep ?? this.currentStep,
        draftProfile: draftProfile ?? this.draftProfile,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage,
        directEditStepIndex: directEditStepIndex == _sentinel
            ? this.directEditStepIndex
            : directEditStepIndex as int?,
        isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
        isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      );
}

const _sentinel = Object();
