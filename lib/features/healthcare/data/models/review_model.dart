
import 'package:equatable/equatable.dart';
import 'package:super_app/features/user/data/models/user_model/user.dart';
import 'package:super_app/features/user/data/models/user_model/user.dart';

import '../../../user/data/models/user_model/user_model.dart';

class Review extends Equatable {
  final int id;
  final User user;
  final String rate;
  final String review;

  const Review({
    required this.id,
    required this.user,
    required this.rate,
    required this.review,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? 0,
      user: User.fromJson(json['user'] ?? {}),
      rate: json['rate']?.toString() ?? '',
      review: json['review'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, user, rate, review];
}