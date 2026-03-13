import 'package:equatable/equatable.dart';

import '../../../../home/data/models/prop_model/prop_model.dart';
import 'property.dart';
// import 'related.dart';

class PropDetailModel extends Equatable {
  final Property? property;
  final List<PropModel>? related;

  const PropDetailModel({this.property, this.related});

  factory PropDetailModel.fromJson(Map<String, dynamic> json) {
    return PropDetailModel(
      property: json['property'] == null
          ? null
          : Property.fromJson(json['property'] as Map<String, dynamic>),
      related: (json['related'] as List<dynamic>?)
          ?.map((e) => PropModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'property': property?.toJson(),
        'related': related?.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [property, related];
}
