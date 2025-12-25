import 'package:equatable/equatable.dart';

class SendCodeEntity extends Equatable {
  final String phone;

  const SendCodeEntity({required this.phone});

  @override
  List<Object?> get props => [phone];
}
