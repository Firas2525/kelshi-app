import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final int? languageId;
  final String? address;

  const Address({this.languageId, this.address});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        languageId: json['language_id'] as int?,
        address: json['address'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'language_id': languageId,
        'address': address,
      };

  @override
  List<Object?> get props => [languageId, address];
}
