  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'update_profile_state.dart';
  import 'package:talas_jarnama/features/profile/domain/usecases/update_profile_usecase.dart';
  import 'package:talas_jarnama/features/profile/data/model/update_profile_request.dart';

  class UpdateProfileCubit extends Cubit<UpdateProfileState> {
    final UpdateProfileUsecase updateProfileUsecase;

    UpdateProfileCubit({required this.updateProfileUsecase})
      : super(const UpdateProfileState());

    Future<void> updateProfile(UpdateProfileRequest request) async {
      emit(state.copyWith(status: UpdateProfileStatus.loading));

      try {
        await updateProfileUsecase.call(request);
        emit(state.copyWith(status: UpdateProfileStatus.success));
      } catch (e) {
        emit(
          state.copyWith(status: UpdateProfileStatus.error, error: e.toString()),
        );
      }
    }
  }
