enum UpdateProfileStatus { initial, loading, success, error }

class UpdateProfileState {
  final UpdateProfileStatus status;
  final String? error;

  const UpdateProfileState({
    this.status = UpdateProfileStatus.initial,
    this.error,
  });

  UpdateProfileState copyWith({UpdateProfileStatus? status, String? error}) {
    return UpdateProfileState(
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }
}
