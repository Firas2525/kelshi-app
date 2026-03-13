import 'package:equatable/equatable.dart';

class GModelServReview extends Equatable {
  final int? id;
  final int? rating;
  final String? feedback;
  final int? userId;
  final String? userName;
  final String? userImage;
  final int? serviceId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const GModelServReview({
    this.id,
    this.rating,
    this.feedback,
    this.userId,
    this.userName,
    this.userImage,
    this.serviceId,
    this.createdAt,
    this.updatedAt,
  });

  factory GModelServReview.fromJson(Map<String, dynamic> json) {
    return GModelServReview(
      id: json['id'] as int?,
      rating: json['rating'] as int?,
      feedback: json['feedback'] as String?,
      userId: json['user_id'] as int?,
      serviceId: json['service_id'] as int?,
      userName: json['user_name'] as String?,
      userImage: json['user_image'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'rating': rating,
        'feedback': feedback,
        'user_id': userId,
        'user_name': userName,
        'user_image': userImage,
        'service_id': serviceId,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      rating,
      feedback,
      userId,
      userName,
      userImage,
      serviceId,
      createdAt,
      updatedAt,
    ];
  }
}
