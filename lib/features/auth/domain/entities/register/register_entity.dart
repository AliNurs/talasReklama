import 'package:equatable/equatable.dart';

class RegisterEntity extends Equatable {
  final String phone;
  final String password;
  final String? firstName;
  final String? lastName;

  const RegisterEntity({
    required this.phone,
    required this.password,
    this.firstName,
    this.lastName,
  });

  @override
  List<Object?> get props => [phone, password, firstName, lastName];
}
