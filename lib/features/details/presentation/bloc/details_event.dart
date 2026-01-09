import 'package:equatable/equatable.dart';

abstract class DetailsEvent extends Equatable {
  const DetailsEvent();
}

class DetailsStarted extends DetailsEvent {
  final int id;

  const DetailsStarted(this.id);

  @override
  List<Object> get props => [id];
}
