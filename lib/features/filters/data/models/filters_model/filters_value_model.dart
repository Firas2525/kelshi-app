import 'package:equatable/equatable.dart';

class FiltersValueModel extends Equatable {
  final String? value;
  final String? name;

  const FiltersValueModel({this.value, this.name});

  factory FiltersValueModel.fromJson(Map<String, dynamic> json) =>
      FiltersValueModel(
        value: json['value'] as String?,
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'value': value,
        'name': name,
      };

  @override
  List<Object?> get props => [value, name];
}
