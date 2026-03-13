import 'package:equatable/equatable.dart';

class ClosedDate extends Equatable {
  final String? date;
  final bool? isClosed;

  const ClosedDate({this.date, this.isClosed});

  factory ClosedDate.fromJson(Map<String, dynamic> json) => ClosedDate(
        date: json['date'] as String?,
        isClosed: json['is_closed'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'date': date,
        'is_closed': isClosed,
      };

  @override
  List<Object?> get props => [date, isClosed];
}
