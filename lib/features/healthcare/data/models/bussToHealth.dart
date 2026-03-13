import 'package:super_app/features/healthcare/data/models/doctor_model.dart';

import '../../../home/data/models/business_model/business_model.dart';
import '../../../home/data/models/business_model/working_time.dart';
import 'pharmacy_model.dart' as pharmacy_model;
import 'clinic_model.dart' as clinic_model;

dynamic businessToSpecificModel(BusinessModel business) {
  switch (business.type?.toLowerCase()) {
    case 'pharmacy':
      return pharmacy_model.PharmacyModel(
        id: business.id ?? 0,
        email: '', // BusinessModel لا يحتوي على email
        phone: '', // ولا phone، يمكن تزويدها من بيانات إضافية
        isActive: business.isActive ?? false,
        homeVisit: false,
        callBooking: false,
        distance:"",
        workingTimes:business.workingTimes??[],
        name: business.name ?? '',
        address: business.address ?? '',
        contactInfo: business.contactInfo ?? '',
        generalInfo: business.generalInfo ?? '',
        timeInfo: business.timeInfo ?? '',
        description: business.description ?? '',
        city: business.city == null
            ? const pharmacy_model.City(id: 0, image: null, name: '', isActive: false)
            : pharmacy_model.City(
                id: business.city?.id ?? 0,
                image: business.city?.image?.toString(),
                name: business.city?.name ?? '',
                isActive: business.city?.isActive ?? false,
              ),
        images: business.images?.map((e) => e.toString()).toList() ?? [],
        lat: business.lat ?? '',
        lng: business.lng ?? '',
        logo: business.logo ?? '',
        closedDates: const [], type: '',
        services: [], additionalServices: [], isSaved: false, reviews: [], avgRate: null,
      );

    case 'clinic':
      return clinic_model.ClinicModel(
        id: business.id ?? 0,
        type: business.type ?? '',
        email: null,
        phone: '',
        distance:"",
        isActive: business.isActive ?? false,
        homeVisit: false,
        workingTimes:business.workingTimes ??[], //error
        callBooking: false,
        name: business.name ?? '',
        address: business.address ?? '',
        contactInfo: business.contactInfo ?? '',
        generalInfo: business.generalInfo ?? '',
        timeInfo: business.timeInfo ?? '',
        description: business.description ?? '',
        city: business.city == null
            ? const clinic_model.City(id: 0, image: null, name: '', isActive: false)
            : clinic_model.City(
                id: business.city?.id ?? 0,
                image: business.city?.image?.toString(),
                name: business.city?.name ?? '',
                isActive: business.city?.isActive ?? false,
              ),
        images: business.images?.map((e) => e.toString()).toList() ?? [],
        lat: business.lat ?? '',
        lng: business.lng ?? '',
        logo: business.logo ?? '',
        closedDates: const [],
        isSaved: false, reviews: [], avgRate: null,
      );

    default:
      throw Exception(
          'Unknown business type: ${business.type}. Expected "pharmacy" or "clinic".');
  }
}