import 'package:equatable/equatable.dart';

class AvgReviewModel extends Equatable {
  final String? reviewableType;
  final String? reviewableId;
  final double? avgRate;
  final int? totalReviews;
  final String? reviewedName;

  const AvgReviewModel({
    this.reviewableType,
    this.reviewableId,
    this.avgRate,
    this.totalReviews,
    this.reviewedName,
  });

  factory AvgReviewModel.fromJson(Map<String, dynamic> json) {
    return AvgReviewModel(
      reviewableType: json['reviewable_type'] as String?,
      reviewableId: json['reviewable_id'] as String?,
      avgRate: (json['avg_rate'] as num?)?.toDouble(),
      totalReviews: json['total_reviews'] as int?,
      reviewedName: json['reviewed_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'reviewable_type': reviewableType,
        'reviewable_id': reviewableId,
        'avg_rate': avgRate,
        'total_reviews': totalReviews,
        'reviewed_name': reviewedName,
      };

  @override
  List<Object?> get props {
    return [
      reviewableType,
      reviewableId,
      avgRate,
      totalReviews,
      reviewedName,
    ];
  }
}
