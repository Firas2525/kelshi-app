class AppApi {
  // base url
  // live:    https://dash.kelshi.com
  // staging: https://kolishi.start-tech.ae
  static const String baseWebSiteUrl = 'https://kelshi.com';
  static const String baseUrl = 'https://dash.kelshi.com';
  static const String version = 'api/v1';
  static const String login = '$baseUrl/$version/users/auth/login-email';
  static const String register = '$baseUrl/$version/users/auth/register';
  static const String forgotPass =
      '$baseUrl/$version/users/auth/forgot-password';
  static const String sendVerOtp =
      '$baseUrl/$version/users/auth/send-otp-verification';
  static const String verifyOtp =
      '$baseUrl/$version/users/auth/verify-email-otp';
  static const String getCities = '$baseUrl/$version/city/get-cities';

  static String getBusiness(String? query) =>
      '$baseUrl/$version/businesses${query == null ? '' : '?$query'}';

  static String getProp(String? query) =>
      '$baseUrl/$version/property/get${query == null ? '' : '?$query'}';
  static const String getPropDetail = '$baseUrl/$version/property/find';

  static const String getAgentList = '$baseUrl/$version/agents';
  static const String saveLeads = '$baseUrl/$version/leads/save';
  static const String getFilters = '$baseUrl/$version/property/details';
  static const String getMaxDistance = '$baseUrl/$version/farthest-distance';

  static String getSubCategories(int categoryID) =>
      '$baseUrl/$version/categories/sub-category/$categoryID';

  static const String getCurrencies = '$baseUrl/$version/currencies';

  static const String saveItem = '$baseUrl/$version/save-items/save';
  static const String saveLaboratory = '$baseUrl/$version/laboratorySave/';
  static const String saveRadiology = '$baseUrl/$version/services/save-radiology';
  static const String getSaveItems =
      '$baseUrl/$version/save-items/user-save-items';
  static const String getCategories =
      "$baseUrl/$version/property/categories-images";
  static const String getVersionCode = "$baseUrl/$version/versions/app-version";
  static const String getSaveCars = '$baseUrl/$version/car/user-save-cars';
  static const String saveCar = '$baseUrl/$version/car/save';
  static const String saveHomeService = '$baseUrl/$version/services/save';
  static const String getSaveHs =
      '$baseUrl/$version/services/user-save-services';
  static const String getPriceRanges = '$baseUrl/$version/price-range';

  //profile
  static const String getCurrentUser = '$baseUrl/$version/users/current-user';
  static const String updateUser = '$baseUrl/$version/users/update';
  static const String changePassword =
      "$baseUrl/$version/users/change-password";
  static const String sendHelp = "$baseUrl/$version/support";

  static const String getPopular = "$baseUrl/$version/search/popular";
  static const String getLatest = "$baseUrl/$version/search/latest";
  static const String getSearchResults = "$baseUrl/$version/search";
  static const String getSuggestionResults = "$baseUrl/$version/search/suggestions";

  //salon
  static const String getServices = "$baseUrl/$version/services";
  static const String bookSalon = "$baseUrl/$version/booking/booking-now";
  static const String addReview = "$baseUrl/$version/reviews/create-review";
  static const String addReviewRadiology = "$baseUrl/$version/services/create-radiology-rate";
  static const String addReviewLaboratory = "$baseUrl/$version/laboratoryReview/review";

  static const String getBookedAppoint =
      "$baseUrl/$version/booking/user-booking";
  static const String cancelAppoint = "$baseUrl/$version/booking/cancel";

  //trips
  static const String getTripsResults = "$baseUrl/$version/trips/search";
  static const String bookingTrip = "$baseUrl/$version/trips/bookings";
  static const String userTrips = "$baseUrl/$version/trips/user-booking";
  static const String getCompany = "$baseUrl/$version/businesses/find_company";

  //healthcare
  static const String getPharmaciesResults =
      "$baseUrl/$version/businesses?category_id=2";
  static const String getProductsResults = "$baseUrl/$version/products";
  static const String getDoctorsResults = "$baseUrl/$version/doctors";
  static const String bookClinic = "$baseUrl/$version/booking/booking-now";

  //cart

  static const String getCartItems = "$baseUrl/$version/cart/items";
  static const String addCartItem = "$baseUrl/$version/cart/add-item";
  static const String increaseItem = "$baseUrl/$version/cart/increase-item";
  static const String decreaseItem = "$baseUrl/$version/cart/decrease-item";
  static const String removeItem = "$baseUrl/$version/cart/remove-item";
  static const String cartCheckout = "$baseUrl/$version/order/checkout-order";

  //cars
  static const String getCarsMakes = "$baseUrl/$version/car/get-make";
  static const String getCarsModel = "$baseUrl/$version/car/get_make_model";
  static const String getCars = "$baseUrl/$version/car/get";
  static const String getCarColors = "$baseUrl/$version/car/get_colors";
  static const String inquiryCar = "$baseUrl/$version/car/create-inquiry";

  //home services
  static const String getServicesCategories =
      '$baseUrl/$version/services/service-type';
  static const String getSuggestedServices =
      '$baseUrl/$version/services/suggested_items';
  static const String getHomeServices = '$baseUrl/$version/services';
  static const String addHomeServiceReview =
      '$baseUrl/$version/services/create-service-rate';

  static String showHomeService(int serviceID) =>
      '$baseUrl/$version/services/show/$serviceID';

  static const String getBusinessById = '$baseUrl/$version/businesses/';
  static const String getDoctorById = '$baseUrl/$version/doctors/';

  static const String getBaseCategories = '$baseUrl/$version/categories';

  // Healthcare
  static const String getHealthcareResults = "$baseUrl/$version/businesses";
  static const String getHospitalsResults =
      "$baseUrl/$version/services/hospitals";
  static const String getHospital = "$baseUrl/$version/services/find_hospital/";
  static const String getLaboratory = "$baseUrl/$version/laboratory/";
  static const String getRadiology = "$baseUrl/$version/services/find_radiology/";
  static const String getLaboratories = "$baseUrl/$version/laboratory";
  static const String getRadiologies = "$baseUrl/$version/services/radiologies";

  // Cars

  static const String getCar = "$baseUrl/$version/car/show";

  //entertainment
  static const String getEntainCategories = "$baseUrl/$version/entertainment/getentertainmentCategories";

  // Start / Home
  static const String getStart = '$baseUrl/$version/home/new';
  static const String addProvider = '$baseUrl/$version/provider_request/save';
  static const String visit = '$baseUrl/$version/visitor';
}
