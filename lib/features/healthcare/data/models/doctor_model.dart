import 'package:equatable/equatable.dart';
import 'review_model.dart';
import '../../../home/data/models/business_model/working_time.dart';
import 'clinic_model.dart';

/// Doctor Model
class DoctorModel extends Equatable {
  final int id;
  final String type;
  final String name;
  final String? email;
  final String phone;
  final bool isActive;
  final String? image;
  final String lat;
  final String lng;
  final String consultationCost;
  final String address;
  final String timeInfo;
  final String description;
  final String specialty;
  final List<WorkingTime> workingTimes;
  final String? businessId;
  final dynamic avgRate;
  final bool homeVisit;
  final bool callBooking;
  final List<dynamic> ownedBusinesses;
  final ClinicModel? memberBusiness;
  final List<Review> reviews;
  final String distance;

























































































































































































































  /// ⭐ القائمة الجديدة
  final List<BookingDate> bookingDate;

  const DoctorModel({
    required this.id,
    required this.type,
    required this.name,
    this.email,
    required this.phone,
    required this.isActive,
    this.image,
    required this.lat,
    required this.lng,
    required this.consultationCost,
    required this.address,
    required this.timeInfo,
    required this.description,
    required this.specialty,
    required this.workingTimes,
    required this.distance,
    this.businessId,
    this.avgRate,
    required this.homeVisit,
    required this.callBooking,
    required this.ownedBusinesses,
    this.memberBusiness,
    required this.reviews,
    required this.bookingDate,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone'] ?? '',
      isActive: (json['is_active'] == 1 || json['is_active'] == true),
      image: json['image'],
      lat: json['lat'] ?? '',
      lng: json['lng'] ?? '',
      consultationCost: json['consultation_cost'] ?? '',
      address: json['address'] ?? '',
      timeInfo: json['time_info'] ?? '',
      description: json['description'] ?? '',
      specialty: json['specialty'] ?? '',
      distance: json['distance'] ?? '',
      workingTimes: (json['working_times'] as List<dynamic>?)
          ?.map((e) => WorkingTime.fromJson(e))
          .toList() ??
          [],
      businessId: json['business_id']?.toString(),
      avgRate: json['avg_rate'],
      homeVisit: json['home_visit'] ?? false,
      callBooking: json['call_booking'] ?? false,
      ownedBusinesses: json['owned_businesses'] ?? [],
      memberBusiness: json['member_business'] != null
          ? ClinicModel.fromJson(json['member_business'])
          : null,
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => Review.fromJson(e))
          .toList() ??
          [],

      /// ⭐ هنا نقرأ القائمة الجديدة
      bookingDate: (json['booking_date'] as List<dynamic>?)
          ?.map((e) => BookingDate.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "type": type,
      "name": name,
      "email": email,
      "phone": phone,
      "is_active": isActive,
      "image": image,
      "lat": lat,
      "lng": lng,
      "distance": distance,
      "consultation_cost": consultationCost,
      "address": address,
      "time_info": timeInfo,
      "description": description,
      "specialty": specialty,
      "working_times": workingTimes.map((e) => e.toJson()).toList(),
      "business_id": businessId,
      "avg_rate": avgRate,
      "home_visit": homeVisit,
      "call_booking": callBooking,
      "owned_businesses": ownedBusinesses,
      "member_business": memberBusiness,
      "reviews": reviews,

      /// ⭐ الحفظ في JSON
      "booking_date": bookingDate.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    type,
    name,
    email,
    phone,
    isActive,
    image,
    lat,
    lng,
    consultationCost,
    address,
    timeInfo,
    description,
    specialty,
    workingTimes,
    businessId,
    avgRate,
    homeVisit,
    callBooking,
    ownedBusinesses,
    memberBusiness,
    reviews,
    distance,
    bookingDate, // ⭐ تمت إضافتها هنا
  ];
}




class BookingDate {
  final String date;
  final String dayName;
  final bool isClosed;
  final String timeInfo;

  BookingDate({
    required this.date,
    required this.dayName,
    required this.isClosed,
    required this.timeInfo,
  });

  factory BookingDate.fromJson(Map<String, dynamic> json) {
    return BookingDate(
      date: json['date'] ?? '',
      dayName: json['day_name'] ?? '',
      isClosed: json['is_closed'] ?? false,
      timeInfo: json['time_info'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "date": date,
      "day_name": dayName,
      "is_closed": isClosed,
      "time_info": timeInfo,
    };
  }
}
