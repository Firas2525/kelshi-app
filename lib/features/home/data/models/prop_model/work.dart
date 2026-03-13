import 'package:equatable/equatable.dart';

class Work extends Equatable {
  final int? languageId;
  final dynamic work;

  const Work({this.languageId, this.work});

  factory Work.fromJson(Map<String, dynamic> json) => Work(
        languageId: json['language_id'] as int?,
        work: json['work'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
        'language_id': languageId,
        'work': work,
      };

  @override
  List<Object?> get props => [languageId, work];
}
