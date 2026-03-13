import 'package:equatable/equatable.dart';
import 'package:super_app/app.dart';

import '../utils/enums.dart';

class ParamsModel extends Equatable {
  final int? page;
  final int? rowCount;
  final int? maxDistance;
  final String? keyword;
  final int? subCategoryID;
  final List<int>? subCategoriesIDs;
  final int? cityID;
  final ObjectType? objectType;
  final bool isEnd;
  final HealthcareType? healthcareType;

  const ParamsModel(
      {this.page,
      this.rowCount = App.rowCountHttp,
      this.keyword,
      this.subCategoryID,
      this.subCategoriesIDs,
      this.cityID,
      this.objectType,
      this.healthcareType,
      this.maxDistance=-1,
      required this.isEnd});

  ParamsModel copyWith({
    int? page,
    int? rowCount,
    String? keyword,
    int? subCategoryID,
    List<int>? subCategoriesIDs,
    int? cityID,
    int? maxDistance,
    ObjectType? objectType,
    HealthcareType? healthcareType,
    bool? isEnd,
  }) {
    return ParamsModel(
      page: page ?? this.page,
      rowCount: rowCount ?? this.rowCount,
      keyword: keyword ?? this.keyword,
      healthcareType: healthcareType ?? this.healthcareType,
      subCategoryID: subCategoryID ?? this.subCategoryID,
      subCategoriesIDs: subCategoriesIDs ?? this.subCategoriesIDs,
      cityID: cityID ?? this.cityID,
      objectType: objectType ?? this.objectType,
      isEnd: isEnd ?? this.isEnd,
      maxDistance: maxDistance ?? this.maxDistance,
    );
  }

  String? _objectType() {
    switch (objectType) {
      case null:
        return null;
      case ObjectType.property:
        return '1';
      case ObjectType.salon:
        return '3';
      case ObjectType.transport:
        return '';
      case ObjectType.cars:
        return '';
      case ObjectType.healthcare:
        return '';
      case ObjectType.homeservices:
        return '';
    }
  }

  String toQuery() {
    String query = '';

    if (page != null) {
      query = '$query${'page=$page&'}';
    }
    if (objectType != null) {
      query = '$query${'category_id=${_objectType()!}&'}';
    }
    if (keyword != null) {
      if (keyword!.isNotEmpty) {
        query = '$query${'keyword=$keyword&'}';
      }
    }
    if (cityID != null) {
      query = '$query${'city_id=$cityID&'}';
    }
    if (subCategoryID != null) {
      query = '$query${'subCategory_id=$subCategoryID&'}';
    }
    int index = 0;
    subCategoriesIDs?.forEach((element) {
      query = '$query${'subCategory_id[$index]=$element&'}';
      index = index + 1;
    });
    if (query.isNotEmpty && query.endsWith('&')) {
      query = query.substring(0, query.length - 1);
    }

    return query;
  }

  @override
  List<Object?> get props =>
      [page, rowCount, objectType, keyword, cityID, subCategoryID, isEnd];
}
