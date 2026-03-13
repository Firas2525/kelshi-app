import 'package:equatable/equatable.dart';

class ContactInfo extends Equatable {
  final int? languageId;
  final dynamic contactInfo;

  const ContactInfo({this.languageId, this.contactInfo});

  factory ContactInfo.fromJson(Map<String, dynamic> json) => ContactInfo(
        languageId: json['language_id'] as int?,
        contactInfo: json['contact_info'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
        'language_id': languageId,
        'contact_info': contactInfo,
      };

  @override
  List<Object?> get props => [languageId, contactInfo];
}
