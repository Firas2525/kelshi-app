import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final String? propertyType;
  final String? offeringType;
  final String? status;
  final String? name;
  final String? image;

  const CategoryModel({
    this.propertyType,
    this.offeringType,
    this.status,
    this.name,
    this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      propertyType: json['property_type'] as String?,
      offeringType: json['offering_type'] as String?,
      name: json['name'] as String?,
      status: json['status'] as String?,
      image: json['image'] as String?,
    );
  }

  static Map<String, List<CategoryModel>> extractGroupedProperties(
      Map<String, dynamic> data) {
    final Map<String, List<CategoryModel>> grouped = {};

    data.forEach((sectionKey, section) {
      if (section['subCat'] is Map<String, dynamic>) {
        final List<CategoryModel> items = [];
        section['subCat'].forEach((key, value) {
          items.add(CategoryModel.fromJson(value));
        });
        grouped[section['name']] = items;
      }
    });

    return grouped;
  }

  @override
  List<Object?> get props => [propertyType, offeringType, status, image];
}
