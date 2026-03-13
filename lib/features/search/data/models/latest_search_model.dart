import 'package:equatable/equatable.dart';

class LatestSearchModel extends Equatable {
  final int? id;
  final int? userId;
  final String? keyword;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const LatestSearchModel({
    this.id,
    this.userId,
    this.keyword,
    this.createdAt,
    this.updatedAt,
  });

  factory LatestSearchModel.fromJson(Map<String, dynamic> json) {
    return LatestSearchModel(
      id: json['id'] as int?,
      userId: json['user_id'] as int?,
      keyword: json['keyword'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'keyword': keyword,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, userId, keyword, createdAt, updatedAt];
}
