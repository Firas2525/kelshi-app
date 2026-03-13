import 'package:equatable/equatable.dart';

class CurrencyModel extends Equatable {
  final int? id;
  final String? currency;
  final String? iso;
  final String? symbol;
  final num? convertFromDefault;
  final int? isDefault;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CurrencyModel({
    this.id,
    this.currency,
    this.iso,
    this.symbol,
    this.convertFromDefault,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) => CurrencyModel(
        id: json['id'] as int?,
        currency: json['currency'] as String?,
        iso: json['iso'] as String?,
        symbol: json['symbol'] as String?,
        convertFromDefault: json['convert_from_default'] as num?,
        isDefault: json['is_default'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'currency': currency,
        'iso': iso,
        'symbol': symbol,
        'convert_from_default': convertFromDefault,
        'is_default': isDefault,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      currency,
      iso,
      symbol,
      convertFromDefault,
      isDefault,
      createdAt,
      updatedAt,
    ];
  }
}
