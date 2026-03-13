import 'package:equatable/equatable.dart';

import 'package:equatable/equatable.dart';

class Hospital extends Equatable {
  final int id;
  final String title;
  final String description;
  final String locationName;
  final String phone;
  final String? startTime;
  final String? endTime;
  final double lat;
  final double lng;
  final String distance;
  final List<String> images;
  final List<HospitalService> services;
  final List<HospitalFaq> faqs;

  const Hospital({
    required this.id,
    required this.title,
    required this.description,
    required this.locationName,
    required this.phone,
    this.startTime,
    this.endTime,
    required this.lat,
    required this.lng,
    required this.distance,
    required this.images,
    required this.services,
    required this.faqs,
  });

  factory Hospital.fromJson(Map<String, dynamic> json) {
    return Hospital(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      locationName: json['location']['name'] ?? '',
      phone: json['phone'] ?? '',
      startTime: json['start_time'],
      endTime: json['end_time'],
      lat: double.parse(json['lat'].toString()),
      lng: double.parse(json['lng'].toString()),
      distance: json['distance'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      services: (json['services'] as List<dynamic>? ?? [])
          .map((e) => HospitalService.fromJson(e))
          .toList(),
      faqs: (json['faqs'] as List<dynamic>? ?? [])
          .map((e) => HospitalFaq.fromJson(e))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    locationName,
    phone,
    startTime,
    endTime,
    lat,
    lng,
    distance,
    images,
    services,
    faqs,
  ];
}


class HospitalService extends Equatable {
  final int id;
  final String title;
  final String description;
  final String image;

  const HospitalService({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
  });

  factory HospitalService.fromJson(Map<String, dynamic> json) {
    return HospitalService(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, title, description, image];
}



class HospitalFaq extends Equatable {
  final int id;
  final String question;
  final String answer;

  const HospitalFaq({
    required this.id,
    required this.question,
    required this.answer,
  });

  factory HospitalFaq.fromJson(Map<String, dynamic> json) {
    return HospitalFaq(
      id: json['id'],
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, question, answer];
}

