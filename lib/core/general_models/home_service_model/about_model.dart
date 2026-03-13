import 'package:equatable/equatable.dart';

class AboutModel extends Equatable {
	final int? id;
	final String? name;
	final int? languageId;
	final int? serviceId;
	final DateTime? createdAt;
	final DateTime? updatedAt;

	const AboutModel({
		this.id, 
		this.name, 
		this.languageId, 
		this.serviceId, 
		this.createdAt, 
		this.updatedAt, 
	});

	factory AboutModel.fromJson(Map<String, dynamic> json) => AboutModel(
				id: json['id'] as int?,
				name: json['name'] as String?,
				languageId: json['language_id'] as int?,
				serviceId: json['service_id'] as int?,
				createdAt: json['created_at'] == null
						? null
						: DateTime.parse(json['created_at'] as String),
				updatedAt: json['updated_at'] == null
						? null
						: DateTime.parse(json['updated_at'] as String),
			);

	Map<String, dynamic> toJson() => {
				'id': id,
				'name': name,
				'language_id': languageId,
				'service_id': serviceId,
				'created_at': createdAt?.toIso8601String(),
				'updated_at': updatedAt?.toIso8601String(),
			};

	@override
	List<Object?> get props {
		return [
				id,
				name,
				languageId,
				serviceId,
				createdAt,
				updatedAt,
		];
	}
}
