import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/onboarding_entity.dart';
import '../../domain/usecases/get_onboarding_status.dart';
import '../../domain/usecases/set_onboarding_complete.dart';

class OnboardingCubit extends Cubit<OnboardingEntity> {
  final GetOnboardingStatus getStatus;
  final SetOnboardingComplete setComplete;

  OnboardingCubit(this.getStatus, this.setComplete)
      : super(OnboardingEntity(isCompleted: false));

  Future<void> checkStatus() async {
    emit(await getStatus());
  }

  Future<void> complete() async {
    await setComplete();
    emit(OnboardingEntity(isCompleted: true));
  }
}
