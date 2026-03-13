import 'package:equatable/equatable.dart';

class About extends Equatable {
  final int? languageId;
  final dynamic about;

  const About({this.languageId, this.about});

  factory About.fromJson(Map<String, dynamic> json) => About(
        languageId: json['language_id'] as int?,
        about: json['about'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
        'language_id': languageId,
        'about': about,
      };

  @override
  List<Object?> get props => [languageId, about];
}
