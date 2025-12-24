import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String? email;
  final String? username;
  final String phone;
  final String? tgUsername;
  final String? avatar;
  final bool showPhoneFlag;

  const UserEntity({
    this.email,
    this.username,
    required this.phone,
    this.tgUsername,
    this.avatar,
    required this.showPhoneFlag,
  });

  @override
  List<Object?> get props => [
    email,
    username,
    phone,
    tgUsername,
    avatar,
    showPhoneFlag,
  ];
}
