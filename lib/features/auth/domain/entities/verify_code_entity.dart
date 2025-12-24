import 'package:equatable/equatable.dart';

class VerifyCodePhoneEntity extends Equatable {
  final String phone;
  final String code;
  const VerifyCodePhoneEntity({required this.phone, required this.code});

  @override
  List<Object?> get props => [phone, code];
}
