import 'package:equatable/equatable.dart';
import 'package:super_app/features/cars/data/models/car_make_model.dart';

import '../../../../salon/data/models/service_model/business.dart';
import 'image.dart';

class CarColorModel extends Equatable {
  final int? id;
  final String? name;

  const CarColorModel({
    this.id,
    this.name,

  });

  factory CarColorModel.fromJson(Map<String, dynamic> json, {int? saveID}) =>
      CarColorModel(
        id: json['id'] as int?,
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };

  @override
  List<Object?> get props {
    return [
      id,
     name
    ];
  }
}
