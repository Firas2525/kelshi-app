import 'package:equatable/equatable.dart';
import 'package:super_app/core/general_models/home_service_model/g_model_serv_review.dart';
import '../../../features/salon/data/models/service_model/business.dart';
import 'about_model.dart';
import 'service_schedule.dart';
import 'type.dart';

class GModelService extends Equatable {
  final int? id;
  final bool? isActive;
  final String? name;
  final String? providerPhone;
  final String? address;
  final String? price;
  final String? image;
  final List<Type>? types;
  final num? maxBookingsPerDay;
  final dynamic priceType;
  final String? rate;
  final AboutModel? aboutus;
  final List<GModelServReview>? reviw;
  final List<ServiceSchedule>? serviceSchedules;
  final BusinessModel? business;

  const GModelService({
    this.id,
    this.isActive,
    this.name,
    this.providerPhone,
    this.address,
    this.price,
    this.image,
    this.types,
    this.maxBookingsPerDay,
    this.priceType,
    this.rate,
    this.aboutus,
    this.reviw,
    this.serviceSchedules,
    this.business,
  });

  factory GModelService.fromJson(Map<String, dynamic> json) {
    return GModelService(
      id: json['id'] as int?,
      isActive: json['is_active'] as bool?,
      name: json['name'] as String?,
      providerPhone: json['provider_phone'] as String?,
      address: json['address'] as String?,
      price: json['price'] as String?,
      image: json['image'] as String?,
      types: (json['types'] as List<dynamic>?)
          ?.map((e) => Type.fromJson(e as Map<String, dynamic>))
          .toList(),
      maxBookingsPerDay: json['max_bookings_per_day'] as num?,
      priceType: json['price_type'] as dynamic,
      rate: (json['rate'])?.toString(),
      aboutus:
          json['aboutus'] == null ? null : AboutModel.fromJson(json['aboutus']),
      reviw: (json['reviw'] as List<dynamic>?)
          ?.map((e) => GModelServReview.fromJson(e as Map<String, dynamic>))
          .toList(),
      serviceSchedules: (json['service_schedules'] as List<dynamic>?)
          ?.map((e) => ServiceSchedule.fromJson(e as Map<String, dynamic>))
          .toList(),
      business: json['business'] == null
          ? null
          : BusinessModel.fromJson(json['business'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'is_active': isActive,
        'name': name,
        'provider_phone': providerPhone,
        'address': address,
        'price': price,
        'image': image,
        'types': types?.map((e) => e.toJson()).toList(),
        'max_bookings_per_day': maxBookingsPerDay,
        'price_type': priceType,
        'rate': rate,
        'aboutus': aboutus?.toJson(),
        'reviw': reviw?.map((e) => e.toJson()).toList(),
        'service_schedules': serviceSchedules?.map((e) => e.toJson()).toList(),
        'business': business?.toJson(),
      };

  @override
  List<Object?> get props {
    return [
      id,
      isActive,
      name,
      providerPhone,
      address,
      price,
      image,
      types,
      maxBookingsPerDay,
      priceType,
      rate,
      aboutus,
      reviw,
      serviceSchedules,
      business,
    ];
  }
}
