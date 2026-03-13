import 'package:equatable/equatable.dart';

class RadiologyModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final String locationName;
  final String phone;
  final double lat;
  final double lng;
  final CityModel city;
  final String distance;
  final double averageRating;
  final bool isSave;
  final List<String> images;
  final List<WorkingHourModel> workingHours;
  final List<ReviewModel> reviews;
  final List<AvailabilityModel> availability;
  final String timeInfo;
  final List<InsuranceModel> insurances;
  final List<PopularTestModel> popularTests;

  const RadiologyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.locationName,
    required this.phone,
    required this.lat,
    required this.lng,
    required this.city,
    required this.distance,
    required this.averageRating,
    required this.isSave,
    required this.images,
    required this.workingHours,
    required this.reviews,
    required this.availability,
    required this.timeInfo,
    required this.insurances,
    required this.popularTests,
  });

  factory RadiologyModel.fromJson(Map<String, dynamic> json) {
    print(json['workingHours']);
    return RadiologyModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      locationName: json['location_name'] ?? '',
      phone: json['phone'] ?? '',
      lat: double.tryParse(json['lat'].toString()) ?? 0.0,
      lng: double.tryParse(json['lng'].toString()) ?? 0.0,
      city: CityModel.fromJson(json['cities']),
      distance: json['distance'].toString(),
      averageRating: double.tryParse(
            json['average_rating']?.toString() ?? '',
          ) ??
          0.0,
      isSave: json['is_save'] == 1 || json['is_save'] == true,
      images: json['images'] is List ? List<String>.from(json['images']) : [],
      workingHours: json['workingHours'] is List
          ? (json['workingHours'] as List)
              .map((e) => WorkingHourModel.fromJson(e))
              .toList()
          : [],
      reviews: json['reviews'] is List
          ? (json['reviews'] as List)
              .map((e) => ReviewModel.fromJson(e))
              .toList()
          : [],
      availability: json['availability'] is List
          ? (json['availability'] as List)
              .map((e) => AvailabilityModel.fromJson(e))
              .toList()
          : [],
      timeInfo: json['time_info'] ?? '',
      insurances: json['insurances'] is List
          ? (json['insurances'] as List)
              .map((e) => InsuranceModel.fromJson(e))
              .toList()
          : [],
      popularTests: json['popular_tests'] is List
          ? (json['popular_tests'] as List)
              .map((e) => PopularTestModel.fromJson(e))
              .toList()
          : [],
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        locationName,
        phone,
        lat,
        lng,
        city,
        distance,
        averageRating,
        isSave,
        images,
        workingHours,
        reviews,
        availability,
        timeInfo,
        insurances,
        popularTests,
      ];
}

class WorkingHourModel extends Equatable {
  final String day;
  final String? startTime;
  final String? endTime;
  final bool isClosed;

  const WorkingHourModel({
    required this.day,
    this.startTime,
    this.endTime,
    required this.isClosed,
  });

  factory WorkingHourModel.fromJson(Map<String, dynamic> json) {
    return WorkingHourModel(
      day: json['day'] ?? '',
      startTime: json['start_time'],
      endTime: json['end_time'],
      isClosed: json['is_closed'] == 1 || json['is_closed'] == true,
    );
  }

  @override
  List<Object?> get props => [day, startTime, endTime, isClosed];
}

class ReviewModel extends Equatable {
  final int id;
  final int rating;
  final String feedback;
  final UserModel user;

  const ReviewModel({
    required this.id,
    required this.rating,
    required this.feedback,
    required this.user,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'],
      rating: json['rating'] ?? 0,
      feedback: json['feedback'] ?? '',
      user: UserModel.fromJson(json['user']),
    );
  }

  @override
  List<Object?> get props => [id, rating, feedback, user];
}

class UserModel extends Equatable {
  final int id;
  final String name;
  final String? image;

  const UserModel({
    required this.id,
    required this.name,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [id, name, image];
}

class AvailabilityModel extends Equatable {
  final String date;
  final List<AvailableHourModel> availableHours;

  const AvailabilityModel({
    required this.date,
    required this.availableHours,
  });

  factory AvailabilityModel.fromJson(Map<String, dynamic> json) {
    return AvailabilityModel(
      date: json['date'] ?? '',
      availableHours: json['available_hours'] is List
          ? (json['available_hours'] as List)
              .map((e) => AvailableHourModel.fromJson(e))
              .toList()
          : [],
    );
  }

  @override
  List<Object?> get props => [date, availableHours];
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
      startTime: json['start_time'] ?? '',
      endTime: json['end_time'] ?? '',
    );
  }

  @override
  List<Object?> get props => [startTime, endTime];
}

class InsuranceModel extends Equatable {
  final int id;
  final String name;

  const InsuranceModel({
    required this.id,
    required this.name,
  });

  factory InsuranceModel.fromJson(Map<String, dynamic> json) {
    return InsuranceModel(
      id: json['id'],
      name: json['name'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name];
}

class PopularTestModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final String price;

  const PopularTestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
  });

  factory PopularTestModel.fromJson(Map<String, dynamic> json) {
    return PopularTestModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? '',
    );
  }

  @override
  List<Object?> get props => [id, title, description, price];
}

class CityModel extends Equatable {
  final int id;
  final String name;
  final String? image;
  final bool isActive;
  final int countryId;

  const CityModel({
    required this.id,
    required this.name,
    this.image,
    required this.isActive,
    required this.countryId,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      isActive: json['is_active'] == 1,
      countryId: json['country_id'],
    );
  }

  @override
  List<Object?> get props => [id, name, image, isActive, countryId];
}
