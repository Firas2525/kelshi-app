import 'package:equatable/equatable.dart';

class LanguageId extends Equatable {
  final int? id;
  final String? name;

  const LanguageId({this.id, this.name});

  factory LanguageId.fromJson(Map<String, dynamic> json) => LanguageId(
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
