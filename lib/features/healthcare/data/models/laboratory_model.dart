import 'package:equatable/equatable.dart';

import '../../../user/data/models/city_model.dart';
class LaboratoryModel extends Equatable {
  final int id;
  final String name;
  final String phone;
  final String aboutUs;
  final bool isActive;
  final String? image;
  final List<String> images;
  final List<WorkingHourModel> workingHours;
  final List<String>? amenities;
  final List<String>? acceptedInsurance;
  final double lat;
  final double lng;
  final String distance;
  final String locationName;
  final CityModel city;
  final List<PopularTestModel> popularTests;
  final double averageRate;
  final List<LaboratoryReviewModel> reviews;
  final bool isSaved;
  final String timeInfo;
  final List<AvailabilityModel> availability;

  const LaboratoryModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.aboutUs,
    required this.isActive,
    this.image,
    required this.images,
    required this.workingHours,
    this.amenities,
    this.acceptedInsurance,
    required this.lat,
    required this.lng,
    required this.distance,
    required this.locationName,
    required this.city,
    required this.popularTests,
    required this.averageRate,
    required this.reviews,
    required this.isSaved,
    required this.timeInfo,
    required this.availability,
  });
  factory LaboratoryModel.fromJson(Map<String, dynamic> json) {
    return LaboratoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      aboutUs: json['about_us'] ?? '',
      isActive: json['is_active'] == 1,
      image: json['image'],

      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [],

      workingHours: json['working_hours'] != null
          ? (json['working_hours'] as List)
          .map((e) => WorkingHourModel.fromJson(e))
          .toList()
          : [],

      amenities: json['amenities'] != null
          ? List<String>.from(json['amenities'])
          : [],

      acceptedInsurance: json['accepted_insurance'] != null
          ? List<String>.from(json['accepted_insurance'])
          : [],

      lat: json['lat'] != null
          ? double.tryParse(json['lat'].toString()) ?? 0.0
          : 0.0,

      lng: json['lng'] != null
          ? double.tryParse(json['lng'].toString()) ?? 0.0
          : 0.0,

      distance: json['distance']?.toString() ?? '',

      locationName: json['location_name'] ?? '',

      city: json['city'] != null
          ? CityModel.fromJson(json['city'])
          : const CityModel(
        id: 0,
        name: '',
        image: null,
        isActive: false,
      ),

      popularTests: json['popular_tests'] != null
          ? (json['popular_tests'] as List)
          .map((e) => PopularTestModel.fromJson(e))
          .toList()
          : [],

      averageRate: json['average_rate'] != null
          ? double.tryParse(json['average_rate'].toString()) ?? 0.0
          : 0.0,

      reviews: json['reviews'] != null
          ? (json['reviews'] as List)
          .map((e) => LaboratoryReviewModel.fromJson(e))
          .toList()
          : [],

      isSaved: json['is_saved'] ?? false,

      timeInfo: json['time_info'] ?? '',

      availability: json['availability'] != null
          ? (json['availability'] as List)
          .map((e) => AvailabilityModel.fromJson(e))
          .toList()
          : [],
    );
  }


  @override
  List<Object?> get props => [
    id,
    name,
    phone,
    aboutUs,
    isActive,
    image,
    images,
    workingHours,
    amenities,
    acceptedInsurance,
    lat,
    lng,
    distance,
    locationName,
    city,
    popularTests,
    averageRate,
    reviews,
    isSaved,
    timeInfo,
    availability,
  ];
}

class WorkingHourModel extends Equatable {
  final int id;
  final String day;
  final String? startTime;
  final String? endTime;
  final bool isClosed;

  const WorkingHourModel({
    required this.id,
    required this.day,
    this.startTime,
    this.endTime,
    required this.isClosed,
  });

  factory WorkingHourModel.fromJson(Map<String, dynamic> json) {
    return WorkingHourModel(
      id: json['id'],
      day: json['day'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      isClosed: json['is_closed'] == 1,
    );
  }

  @override
  List<Object?> get props => [id, day, startTime, endTime, isClosed];
}


class PopularTestModel extends Equatable {
  final int id;
  final String name;
  final String description;
  final String price;
  final String image;

  const PopularTestModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
  });

  factory PopularTestModel.fromJson(Map<String, dynamic> json) {
    return PopularTestModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [id, name, description, price, image];
}


class LaboratoryReviewModel extends Equatable {
  final int id;
  final int rate;
  final String feedback;
  final String createdAt;
  final ReviewUserModel user;

  const LaboratoryReviewModel({
    required this.id,
    required this.rate,
    required this.feedback,
    required this.createdAt,
    required this.user,
  });

  factory LaboratoryReviewModel.fromJson(Map<String, dynamic> json) {
    return LaboratoryReviewModel(
      id: json['id'],
      rate: json['rate'],
      feedback: json['feedback'],
      createdAt: json['created_at'],
      user: ReviewUserModel.fromJson(json['user']),
    );
  }

  @override
  List<Object?> get props => [id, rate, feedback, createdAt, user];
}

class ReviewUserModel extends Equatable {
  final int id;
  final String name;
  final String? image;

  const ReviewUserModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory ReviewUserModel.fromJson(Map<String, dynamic> json) {
    return ReviewUserModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [id, name,image];
}


class AvailabilityModel extends Equatable {
  final String date;
  final List<AvailableHourModel> hours;

  const AvailabilityModel({
    required this.date,
    required this.hours,
  });

  factory AvailabilityModel.fromJson(Map<String, dynamic> json) {
    return AvailabilityModel(
      date: json['date'],
      hours: (json['available_hours'] as List)
          .map((e) => AvailableHourModel.fromJson(e))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [date, hours];
}

class AvailableHourModel extends Equatable {
  final String startTime;
  final String endTime;

  const AvailableHourModel({
    required this.startTime,
    required this.endTime,
  });

  factory AvailableHourModel.fromJson(Map<String, dynamic> json) {
    return AvailableHourModel(
      startTime: json['start_time'],
      endTime: json['end_time'],
    );
  }

  @override
  List<Object?> get props => [startTime, endTime];
}


