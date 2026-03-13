import 'package:get_it/get_it.dart';
import 'package:super_app/features/booked_appointments/data/datasource/appoint_remote_data_source.dart';
import 'package:super_app/features/booked_appointments/domain/repository/base_appoint_repo.dart';
import 'package:super_app/features/booked_appointments/presentation/controller/appoint_bloc.dart';
import 'package:super_app/features/cars/data/datasource/cars_remote_data_source.dart';
import 'package:super_app/features/cars/data/repository/cars_repo.dart';
import 'package:super_app/features/cars/domain/repository/base_cars_repo.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_makes_uc.dart';
import 'package:super_app/features/cars/domain/usecases/get_cars_uc.dart';
import 'package:super_app/features/cars/presentation/controller/cars_bloc.dart';
import 'package:super_app/features/cart/presentation/controller/cart_bloc.dart';
import 'package:super_app/features/entertainment/data/datasource/entain_remote_data_source.dart';
import 'package:super_app/features/entertainment/domain/usecases/get_entain_categories_uc.dart';
import 'package:super_app/features/filters/data/datasource/filters_remote_data_source.dart';
import 'package:super_app/features/filters/data/repository/filters_repo.dart';
import 'package:super_app/features/filters/domain/repository/base_filters_repo.dart';
import 'package:super_app/features/filters/domain/usecases/get_filters_uc.dart';
import 'package:super_app/features/filters/domain/usecases/get_max_distance.dart';
import 'package:super_app/features/filters/presentation/controller/filters_bloc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_hospital_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_laboratory_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_by_id_uc.dart';
import 'package:super_app/features/healthcare/domain/usecases/get_radiology_uc.dart';
import 'package:super_app/features/home/data/datasource/home_remote_data_source.dart';
import 'package:super_app/features/home/data/repository/home_repo.dart';
import 'package:super_app/features/home/domain/repository/base_home_repo.dart';
import 'package:super_app/features/home/domain/usecases/get_categories_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_prop_list_uc.dart';
import 'package:super_app/features/home/domain/usecases/get_salons_uc.dart';
import 'package:super_app/features/home_service/data/datasource/home_serv_remote_data_source.dart';
import 'package:super_app/features/home_service/domain/usecases/add_home_service_review_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_services_categories_uc.dart';
import 'package:super_app/features/home_service/domain/usecases/get_suggested_services_uc.dart';
import 'package:super_app/features/home_service/presentation/controller/home_serv_bloc.dart';
import 'package:super_app/features/save/data/datasource/save_remote_data_source.dart';
import 'package:super_app/features/save/data/repository/save_repo.dart';
import 'package:super_app/features/save/domain/repository/base_save_repo.dart';
import 'package:super_app/features/save/domain/usecases/get_save_car_uc.dart';
import 'package:super_app/features/save/domain/usecases/get_save_items_uc.dart';
import 'package:super_app/features/save/domain/usecases/save_prop_uc.dart';
import 'package:super_app/features/home/presentation/controller/home_bloc.dart';
import 'package:super_app/features/profile/domain/usecases/send_help_uc.dart';
import 'package:super_app/features/property/data/datasource/prop_remote_data_source.dart';
import 'package:super_app/features/property/data/repository/prop_repo.dart';
import 'package:super_app/features/property/domain/repository/base_prop_repo.dart';
import 'package:super_app/features/property/domain/usecases/get_agent_list_uc.dart';
import 'package:super_app/features/property/domain/usecases/get_prop_detail_uc.dart';
import 'package:super_app/features/profile/data/datasource/profile_Remote_data_source.dart';
import 'package:super_app/features/profile/data/repository/profile_repo.dart';
import 'package:super_app/features/profile/domain/repository/base_profile_repo.dart';
import 'package:super_app/features/profile/domain/usecases/get_current_user_uc.dart';
import 'package:super_app/features/profile/domain/usecases/update_user_uc.dart';
import 'package:super_app/features/profile/presentation/controller/profile_bloc.dart';
import 'package:super_app/features/profile/domain/usecases/save_leads_uc.dart';
import 'package:super_app/features/property/presentation/controller/prop_bloc.dart';
import 'package:super_app/features/salon/data/datasource/salon_remote_data_source.dart';
import 'package:super_app/features/salon/domain/repository/base_salon_repo.dart';
import 'package:super_app/features/salon/domain/usecases/book_salon_uc.dart';
import 'package:super_app/features/salon/domain/usecases/get_services_salon_uc.dart';
import 'package:super_app/features/salon/presentation/controller/salon_bloc.dart';
import 'package:super_app/features/save/presentation/controller/save_bloc.dart';
import 'package:super_app/features/search/data/datasource/search_remote_data_source.dart';
import 'package:super_app/features/search/data/repository/search_repo.dart';
import 'package:super_app/features/search/domain/repository/base_search_repo.dart';
import 'package:super_app/features/search/domain/usecases/get_latest_search_uc.dart';
import 'package:super_app/features/search/domain/usecases/get_popular_search_uc.dart';
import 'package:super_app/features/search/domain/usecases/get_suggestions_uc.dart';
import 'package:super_app/features/search/domain/usecases/search_uc.dart';
import 'package:super_app/features/search/domain/usecases/sent_keyword_uc.dart';
import 'package:super_app/features/search/presentation/controller/search_bloc.dart';
import 'package:super_app/features/start/presentation/controller/start_bloc.dart';
import 'package:super_app/features/user/data/datasource/user_remote_data_source.dart';
import 'package:super_app/features/user/data/repository/user_repo.dart';
import 'package:super_app/features/user/domain/repository/base_user_repo.dart';
import 'package:super_app/features/user/domain/usecases/forgot_pass_uc.dart';
import 'package:super_app/features/user/domain/usecases/get_cities_uc.dart';
import 'package:super_app/features/user/domain/usecases/login_uc.dart';
import 'package:super_app/features/user/domain/usecases/register_uc.dart';
import 'package:super_app/features/user/domain/usecases/verify_otp_uc.dart';
import 'package:super_app/features/user/presentation/controller/user_bloc.dart';

import '../../features/booked_appointments/data/repository/appoint_repo.dart';
import '../../features/booked_appointments/domain/usecases/decline_appoint_uc.dart';
import '../../features/booked_appointments/domain/usecases/get_appoint_list_uc.dart';
import '../../features/cars/domain/usecases/get_cars_models_uc.dart';
import '../../features/cars/domain/usecases/inquiry_car_uc.dart';
import '../../features/cart/data/datasource/cart_remote_data_source.dart';
import '../../features/cart/data/repository/cart_repo.dart';
import '../../features/cart/domain/repository/base_cart_repo.dart';
import '../../features/cart/domain/usecases/add_cart_item_uc.dart';
import '../../features/cart/domain/usecases/cart_checkout_uc.dart';
import '../../features/cart/domain/usecases/change_quantity_uc.dart';
import '../../features/cart/domain/usecases/get_cart_items.dart';
import '../../features/entertainment/data/repository/entain_repo.dart';
import '../../features/entertainment/domain/repository/base_entain_repo.dart';
import '../../features/entertainment/presentation/controller/entain_bloc.dart';
import '../../features/filters/domain/usecases/get_sub_categories_uc.dart';
import '../../features/healthcare/data/datasource/healthcare_remote_data_source.dart';
import '../../features/healthcare/data/repository/healthcare_repo.dart';
import '../../features/healthcare/domain/repository/base_healthcare_repo.dart';
import '../../features/healthcare/domain/usecases/add_rate.dart';
import '../../features/healthcare/domain/usecases/book_clinic.dart';
import '../../features/healthcare/domain/usecases/get_clinics_uc.dart';
import '../../features/healthcare/domain/usecases/get_doctors.dart';
import '../../features/healthcare/domain/usecases/get_doctors_and_nurses.dart';
import '../../features/healthcare/domain/usecases/get_healthcare.dart';
import '../../features/healthcare/domain/usecases/get_hospital_by_id_uc.dart';
import '../../features/healthcare/domain/usecases/get_laboratory_by_id_uc.dart';
import '../../features/healthcare/domain/usecases/get_nurses.dart';
import '../../features/healthcare/domain/usecases/get_pharmacies_uc.dart';
import '../../features/healthcare/domain/usecases/get_products.dart';
import '../../features/healthcare/presentation/controller/healthcare_bloc.dart';
import '../../features/home/domain/usecases/get_save_items_uc.dart';
import '../../features/home/domain/usecases/save_item_uc.dart';
import '../../features/home_service/data/repository/home_serv_repo.dart';
import '../../features/home_service/domain/repository/base_home_serv_repo.dart';
import '../../features/home_service/domain/usecases/get_service_uc.dart';
import '../../features/home_service/domain/usecases/get_services_uc.dart';
import '../../features/profile/domain/usecases/change_pass_uc.dart';
import '../../features/profile/domain/usecases/get_cur_list_uc.dart';
import '../../features/salon/data/repository/salon_repo.dart';
import '../../features/salon/domain/usecases/add_review_uc.dart';
import '../../features/save/domain/usecases/get_save_hs_uc.dart';
import '../../features/save/domain/usecases/save_car_uc.dart';
import '../../features/save/domain/usecases/save_hs_uc.dart';
import '../../features/save/domain/usecases/save_salon_uc.dart';
import '../../features/start/data/datasource/start_remote_data_source.dart';
import '../../features/start/data/repository/start_repo.dart';
import '../../features/start/domain/repository/base_start_repo.dart';
import '../../features/start/domain/usecases/add_provider_uc.dart';
import '../../features/start/domain/usecases/get_business_by_id_uc.dart';
import '../../features/start/domain/usecases/get_categories_uc.dart';
import '../../features/start/domain/usecases/get_start_uc.dart';
import '../../features/trip/data/datasource/trips_remote_data_source.dart';
import '../../features/trip/data/repository/trips_repo.dart';
import '../../features/trip/domain/repository/base_trips_repo.dart';
import '../../features/trip/domain/usecases/booking_trip_uc.dart';
import '../../features/trip/domain/usecases/get_cities.dart';
import '../../features/trip/domain/usecases/get_company_uc.dart';
import '../../features/trip/domain/usecases/get_trips_search_uc.dart';
import '../../features/trip/domain/usecases/get_user_trips_uc.dart';
import '../../features/trip/presentation/controller/trip_bloc.dart';

final sl = GetIt.instance;

class ServicesLocator {
  void init() {
    //Bloc
    sl.registerFactory(() => UserBloc(sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => HomeBloc(sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => PropBloc(sl(), sl(), sl()));
    sl.registerFactory(() => FiltersBloc(sl(), sl(), sl(), sl()));
    sl.registerFactory(() => ProfileBloc(sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => SearchBloc(sl(), sl(), sl(), sl(), sl(), sl(),
        sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => SalonBloc(sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => AppointBloc(sl(), sl()));
    sl.registerFactory(() => CarsBloc(sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => CartBloc(sl(), sl(), sl(), sl()));
    sl.registerFactory(
        () => SaveBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(
        () => StartBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => HealthcareBloc(sl(), sl(), sl(), sl(), sl(), sl(),
        sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => HomeServBloc(sl(), sl(), sl(), sl(), sl(), sl()));
    sl.registerFactory(() => EntainBloc(sl()));

    //auth usecases
    sl.registerLazySingleton(() => GetCitiesUc(sl()));
    sl.registerLazySingleton(() => RegisterUc(sl()));
    sl.registerLazySingleton(() => LoginUc(sl()));
    sl.registerLazySingleton(() => ForgotPassUc(sl()));
    sl.registerLazySingleton(() => VerifyOtpUc(sl()));

    //home usecases
    sl.registerLazySingleton(() => GetSalonsUc(sl()));
    sl.registerLazySingleton(() => GetPropListUc(sl()));
    sl.registerLazySingleton(() => SaveItemUc(sl()));
    //  sl.registerLazySingleton(() => GetSaveServicesUc(sl()));
    sl.registerLazySingleton(() => GetCategoriesUc(sl()));
    sl.registerLazySingleton(() => GetSaveItemsUc(sl()));

    //prop usecases
    sl.registerLazySingleton(() => GetPropDetailUc(sl()));
    sl.registerLazySingleton(() => GetAgentListUc(sl()));

    //filters usecases
    sl.registerLazySingleton(() => GetFiltersUc(sl()));
    sl.registerLazySingleton(() => GetSubCategoriesUc(sl()));
    sl.registerLazySingleton(() => GetMaxDistanceUc(sl()));

    //profile usecases
    sl.registerLazySingleton(() => GetCurrentUserUc(sl()));
    sl.registerLazySingleton(() => ChangePassUc(sl()));
    sl.registerLazySingleton(() => UpdateUserUc(sl()));
    sl.registerLazySingleton(() => SendHelpUc(sl()));
    sl.registerLazySingleton(() => SaveLeadsUc(sl()));
    sl.registerLazySingleton(() => GetCurListUc(sl()));

    //search usecases
    sl.registerLazySingleton(() => GetLatestSearchUc(sl()));
    sl.registerLazySingleton(() => GetPopularSearchUc(sl()));
    sl.registerLazySingleton(() => SentKeywordUc(sl()));
    sl.registerLazySingleton(() => SearchUc(sl()));
    sl.registerLazySingleton(() => GetSuggestionsUc(sl()));

    //Salon usecases
    sl.registerLazySingleton(() => GetServicesSalonUc(sl()));
    sl.registerLazySingleton(() => BookUc(sl()));
    sl.registerLazySingleton(() => AddReviewUc(sl()));

    //trips usecases
    sl.registerLazySingleton(() => GetTripsSearchUc(sl()));
    sl.registerLazySingleton(() => GetSyrianCitiesUc(sl()));
    sl.registerLazySingleton(() => BookingTripUc(sl()));
    sl.registerLazySingleton(() => GetUserTripsUc(sl()));
    sl.registerLazySingleton(() => GetCompanyUc(sl()));
    sl.registerFactory(() => TripsBloc(sl(), sl(), sl(), sl()));
    sl.registerFactory(() => CompanyBloc(sl()));

    //healthcare usecases
    sl.registerLazySingleton(() => GetHealthcareUc(sl()));
    sl.registerLazySingleton(() => GetProductsUc(sl()));
    sl.registerLazySingleton(() => GetDoctorsAndNursesUc(sl()));
    sl.registerLazySingleton(() => BookClinicUc(sl()));
    sl.registerLazySingleton(() => GetPharmaciesUc(sl()));
    sl.registerLazySingleton(() => GetClinicsUc(sl()));
    sl.registerLazySingleton(() => AddRateUc(sl()));
    sl.registerLazySingleton(() => GetDoctorsUc(sl()));
    sl.registerLazySingleton(() => GetNursesUc(sl()));
    sl.registerLazySingleton(() => GetHospitalUc(sl()));
    sl.registerLazySingleton(() => GetHospitalByIdUc(sl()));
    sl.registerLazySingleton(() => GetRadiologyUc(sl()));
    sl.registerLazySingleton(() => GetLaboratoryUc(sl()));
    sl.registerLazySingleton(() => GetRadiologyByIdUc(sl()));
    sl.registerLazySingleton(() => GetLaboratoryByIdUc(sl()));

    //cart usecases
    sl.registerLazySingleton(() => GetCartItemsUc(sl()));
    sl.registerLazySingleton(() => AddCartItemUc(sl()));
    sl.registerLazySingleton(() => ChangeQuantityUc(sl()));
    sl.registerLazySingleton(() => CartCheckoutUc(sl()));

    //appointments usecases
    sl.registerFactory(() => GetAppointListUc(sl()));
    sl.registerFactory(() => DeclineAppointUc(sl()));

    //cars usecases
    sl.registerFactory(() => GetCarsMakesUc(sl()));
    sl.registerFactory(() => GetCarsModelsUc(sl()));
    sl.registerFactory(() => GetCarsUc(sl()));
    sl.registerFactory(() => InquiryCarUc(sl()));

    //save usecases
    sl.registerLazySingleton(() => SavePropUc(sl()));
    sl.registerLazySingleton(() => GetHomeSaveItemsUc(sl()));
    sl.registerLazySingleton(() => GetSaveCarUc(sl()));
    sl.registerLazySingleton(() => SaveCarUc(sl()));
    sl.registerLazySingleton(() => SaveSalonUc(sl()));
    sl.registerLazySingleton(() => SaveHsUc(sl()));
    sl.registerLazySingleton(() => GetSaveHsUc(sl()));

    //home services usecases
    sl.registerLazySingleton(() => GetServicesCategoriesUc(sl()));
    sl.registerLazySingleton(() => GetSuggestedServicesUc(sl()));
    sl.registerLazySingleton(() => GetHomeServicesUc(sl()));
    sl.registerLazySingleton(() => AddHomeServiceReviewUc(sl()));
    sl.registerLazySingleton(() => GetServiceUc(sl()));

    //start usecases
    sl.registerLazySingleton(() => GetStartUc(sl()));
    sl.registerLazySingleton(() => GetBusinessByIdUc(sl()));
    sl.registerLazySingleton(() => AddProviderUc(sl()));
    sl.registerLazySingleton(() => GetBaseCategoriesUc(sl()));

    //Entain usecases
    sl.registerLazySingleton(() => GetEntainCategoriesUc(sl()));

    //Repo
    sl.registerLazySingleton<BaseUserRepo>(() => UserRepo(sl()));
    sl.registerLazySingleton<BaseHomeRepo>(() => HomeRepo(sl()));
    sl.registerLazySingleton<BasePropRepo>(() => PropRepo(sl()));
    sl.registerLazySingleton<BaseFiltersRepo>(() => FiltersRepo(sl()));
    sl.registerLazySingleton<BaseProfileRepo>(() => ProfileRepo(sl()));
    sl.registerLazySingleton<BaseSearchRepo>(() => SearchRepo(sl()));
    sl.registerLazySingleton<BaseSalonRepo>(() => SalonRepo(sl()));
    sl.registerLazySingleton<BaseTripsRepo>(() => TripsRepo(sl()));
    sl.registerLazySingleton<BaseAppointRepo>(() => AppointRepo(sl()));
    sl.registerLazySingleton<BaseCarsRepo>(() => CarsRepo(sl()));
    sl.registerLazySingleton<BaseSaveRepo>(() => SaveRepo(sl()));
    sl.registerLazySingleton<BaseHealthcareRepo>(() => HealthcareRepo(sl()));
    sl.registerLazySingleton<BaseCartRepo>(() => CartRepo(sl()));
    sl.registerLazySingleton<BaseHomeServRepo>(() => HomeServRepo(sl()));
    sl.registerLazySingleton<BaseStartRepo>(() => StartRepo(sl()));
    sl.registerLazySingleton<BaseEntainRepo>(() => EntainRepo(sl()));

    //Data Source
    sl.registerLazySingleton<BaseUserRemoteDataSource>(
        () => UserRemoteDataSource());
    sl.registerLazySingleton<BaseHomeRemoteDataSource>(
        () => HomeRemoteDataSource());
    sl.registerLazySingleton<BasePropRemoteDataSource>(
        () => PropRemoteDataSource());
    sl.registerLazySingleton<BaseFiltersRemoteDataSource>(
        () => FiltersRemoteDataSource());
    sl.registerLazySingleton<BaseProfileRemoteDataSource>(
        () => ProfileRemoteDataSource());
    sl.registerLazySingleton<BaseSearchRemoteDataSource>(
        () => SearchRemoteDataSource());
    sl.registerLazySingleton<BaseSalonRemoteDataSource>(
        () => SalonRemoteDataSource());
    sl.registerLazySingleton<BaseTripsRemoteDataSource>(
        () => TripsRemoteDataSource());
    sl.registerLazySingleton<BaseAppointRemoteDataSource>(
        () => AppointRemoteDataSource());
    sl.registerLazySingleton<BaseCarsRemoteDataSource>(
        () => CarsRemoteDataSource());
    sl.registerLazySingleton<BaseSaveRemoteDataSource>(
        () => SaveRemoteDataSource());
    sl.registerLazySingleton<BaseHealthcareRemoteDataSource>(
        () => HealthCareRemoteDataSource());
    sl.registerLazySingleton<BaseCartRemoteDataSource>(
        () => CartRemoteDataSource());
    sl.registerLazySingleton<BaseHomeServRemoteDataSource>(
        () => HomeServRemoteDataSource());
    sl.registerLazySingleton<BaseStartRemoteDataSource>(
        () => StartRemoteDataSource());
    sl.registerLazySingleton<BaseEntainRemoteDataSource>(
        () => EntainRemoteDataSource());
  }
}
