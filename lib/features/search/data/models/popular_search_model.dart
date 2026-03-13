import 'package:equatable/equatable.dart';

class PopularSearchModel extends Equatable {
  final String? keyword;
  final int? total;

  const PopularSearchModel({
    this.keyword,
    this.total,
  });

  factory PopularSearchModel.fromJson(Map<String, dynamic> json) {
    return PopularSearchModel(
      keyword: json['keyword'] as String?,
      total: json['total'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'keyword': keyword,
      'total': total,
    };
  }

  @override
  List<Object?> get props => [keyword, total];
}
