import 'package:equatable/equatable.dart';
import 'package:super_app/features/cars/data/models/car_model/car_model.dart';
import 'package:super_app/features/healthcare/data/models/clinic_model.dart';
import 'package:super_app/features/healthcare/data/models/doctor_model.dart';
import 'package:super_app/features/healthcare/data/models/hospital_model.dart';
import 'package:super_app/features/healthcare/data/models/pharmacy_model.dart';
import 'package:super_app/features/home/data/models/prop_model/prop_model.dart';
import 'package:super_app/features/property/data/models/prop_detail_model/property.dart';
import 'package:super_app/features/salon/data/models/salon_model/salon_model.dart';
import '../../../../core/general_models/home_service_model/g_model_service.dart';

class SuggestionModel extends Equatable {
  final String keyword;
  final int count;

  const SuggestionModel({
    required this.keyword,
    required this.count,
  });

  factory SuggestionModel.fromJson(Map<String, dynamic> json) {
    // The API may return an item either as {"data": {...}} or directly as {...}
    final raw = json['data'] is Map ? json['data'] as Map<String, dynamic> : json;

    final String keyword = (raw['keyword'] ?? '').toString();
    final int count = raw['count'] is int
        ? raw['count'] as int
        : int.tryParse((raw['count'] ?? '').toString()) ?? 0;

    return SuggestionModel(
      keyword: keyword,
      count: count,
    );
  }

  @override
  List<Object?> get props => [
    keyword,
    count
  ];
}
