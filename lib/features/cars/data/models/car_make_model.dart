import 'package:equatable/equatable.dart';
import 'package:super_app/core/utils/app_api.dart';

class CarMakeModel extends Equatable {
  final int? id;
  final String? name;
  final String? image;
  final String? imageSource;
  final int? carsCount;
  final List<CarYearModel>? years;

  const CarMakeModel(
      {this.id,
      this.name,
      this.image,
      this.carsCount,
      this.imageSource,
      this.years});

  factory CarMakeModel.fromJson(Map<String, dynamic> json) => CarMakeModel(
        id: json['id'] as int?,
        name: json['name'] as String?,
        imageSource: json['image'] as String?,
        image:
            json['image'] == null ? null : '${AppApi.baseUrl}/${json['image']}',
        carsCount: json['cars_count'] as int?,
        years: (json['years'] as List<dynamic>?)
            ?.map((e) => CarYearModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image': image,
        'cars_count': carsCount,
        'images': years?.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [id, name, image, carsCount, years];
}

class CarYearModel extends Equatable {
  final int? year;
  final int? count;

  const CarYearModel({this.year, this.count});

  factory CarYearModel.fromJson(Map<String, dynamic> json) => CarYearModel(
        year: json['year'] as int?,
        count: json['count'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'year': year,
        'count': count,
      };

  @override
  List<Object?> get props => [year, count];
}
