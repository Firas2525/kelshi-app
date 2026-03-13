import 'package:equatable/equatable.dart';

import 'user.dart';

class ReviewModel extends Equatable {
  final int? id;
  final User? user;
  final String? rate;
  final String? review;

  const ReviewModel({this.id, this.user, this.rate, this.review});

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        id: json['id'] as int?,
        user: json['user'] == null
            ? null
            : User.fromJson(json['user'] as Map<String, dynamic>),
        rate: json['rate'] as String?,
        review: json['review'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': user?.toJson(),
        'rate': rate,
        'review': review,
      };

  @override
  List<Object?> get props => [id, user, rate, review];
}
