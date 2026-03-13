import 'package:equatable/equatable.dart';

import 'user.dart';

class UserModel extends Equatable {
  final User? user;
  final String? token;

  const UserModel({this.user, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        user: json['user'] == null
            ? null
            : User.fromJson(json['user'] as Map<String, dynamic>),
        token: json['token'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'user': user?.toJson(),
        'token': token,
      };

  @override
  List<Object?> get props => [user, token];
}
