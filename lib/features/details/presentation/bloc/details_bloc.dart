import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/details/domain/usecases/get_ad_details.dart';

import 'details_event.dart';
import 'details_state.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  final GetAdDetails getAdDetails;

  DetailsBloc({required this.getAdDetails}) : super(DetailsInitial()) {
    on<DetailsStarted>((event, emit) async {
      emit(DetailsLoading());
      try {
        final ad = await getAdDetails(event.id);
        log("DetailsBloc: $ad");
        emit(DetailsSuccess(ad));
      } catch (e) {
        log("DetailsBloc: $e");
        emit(DetailsError(e.toString()));
      }
    });
  }
}
