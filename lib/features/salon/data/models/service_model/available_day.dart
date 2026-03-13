import 'package:equatable/equatable.dart';

class AvailableDay extends Equatable {
  final int? id;
  final String? name;

  const AvailableDay({this.id, this.name});

  factory AvailableDay.fromJson(Map<String, dynamic> json) => AvailableDay(
        id: json['id'] as int?,
        name: json['name'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };

  @override
  List<Object?> get props => [id, name];
}
