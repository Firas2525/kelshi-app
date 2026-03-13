// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `English`
  String get languageSwitch {
    return Intl.message('English', name: 'languageSwitch', desc: '', args: []);
  }

  /// `Skip`
  String get Skip {
    return Intl.message('Skip', name: 'Skip', desc: '', args: []);
  }

  /// `Sign Up`
  String get SignUp {
    return Intl.message('Sign Up', name: 'SignUp', desc: '', args: []);
  }

  /// `and enjoy the most important benefits`
  String get andEnjoy {
    return Intl.message(
      'and enjoy the most important benefits',
      name: 'andEnjoy',
      desc: '',
      args: [],
    );
  }

  /// `users in the UAE`
  String get usersIn {
    return Intl.message(
      'users in the UAE',
      name: 'usersIn',
      desc: '',
      args: [],
    );
  }

  /// `Join more than `
  String get JoinMore {
    return Intl.message(
      'Join more than ',
      name: 'JoinMore',
      desc: '',
      args: [],
    );
  }

  /// `One app that has\neverything you need`
  String get OneApp {
    return Intl.message(
      'One app that has\neverything you need',
      name: 'OneApp',
      desc: '',
      args: [],
    );
  }

  /// `Choose the service you want`
  String get ChooseServiceYouWant {
    return Intl.message(
      'Choose the service you want',
      name: 'ChooseServiceYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Makeup`
  String get Makeup {
    return Intl.message('Makeup', name: 'Makeup', desc: '', args: []);
  }

  /// `Massage`
  String get Massage {
    return Intl.message('Massage', name: 'Massage', desc: '', args: []);
  }

  /// `Skin Care`
  String get SkinCare {
    return Intl.message('Skin Care', name: 'SkinCare', desc: '', args: []);
  }

  /// `Beard Grooming`
  String get BeardGrooming {
    return Intl.message(
      'Beard Grooming',
      name: 'BeardGrooming',
      desc: '',
      args: [],
    );
  }

  /// `Bridal Services`
  String get BridalServices {
    return Intl.message(
      'Bridal Services',
      name: 'BridalServices',
      desc: '',
      args: [],
    );
  }

  /// `Waxing & Hair Removal`
  String get WaxingAndHairRemoval {
    return Intl.message(
      'Waxing & Hair Removal',
      name: 'WaxingAndHairRemoval',
      desc: '',
      args: [],
    );
  }

  /// `Henna`
  String get Henna {
    return Intl.message('Henna', name: 'Henna', desc: '', args: []);
  }

  /// `Nail Services`
  String get NailServices {
    return Intl.message(
      'Nail Services',
      name: 'NailServices',
      desc: '',
      args: [],
    );
  }

  /// `Facial Treatments`
  String get FacialTreatments {
    return Intl.message(
      'Facial Treatments',
      name: 'FacialTreatments',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get SaveChanges {
    return Intl.message(
      'Save Changes',
      name: 'SaveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Reservation`
  String get CancelReservation {
    return Intl.message(
      'Cancel Reservation',
      name: 'CancelReservation',
      desc: '',
      args: [],
    );
  }

  /// `My Booked Appointments`
  String get MyBookedAppointments {
    return Intl.message(
      'My Booked Appointments',
      name: 'MyBookedAppointments',
      desc: '',
      args: [],
    );
  }

  /// `Clinic Name`
  String get ClinicName {
    return Intl.message('Clinic Name', name: 'ClinicName', desc: '', args: []);
  }

  /// `Salon Name`
  String get SalonName {
    return Intl.message('Salon Name', name: 'SalonName', desc: '', args: []);
  }

  /// `Here write the doctor's specialty`
  String get DoctorSpecialtyInfo {
    return Intl.message(
      'Here write the doctor\'s specialty',
      name: 'DoctorSpecialtyInfo',
      desc: '',
      args: [],
    );
  }

  /// `Here we write the services selected by the user`
  String get UserSelectedServices {
    return Intl.message(
      'Here we write the services selected by the user',
      name: 'UserSelectedServices',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get InProgress {
    return Intl.message('In Progress', name: 'InProgress', desc: '', args: []);
  }

  /// `Later`
  String get Later {
    return Intl.message('Later', name: 'Later', desc: '', args: []);
  }

  /// `Completed`
  String get Completed {
    return Intl.message('Completed', name: 'Completed', desc: '', args: []);
  }

  /// `Pharmacies`
  String get Pharmacies {
    return Intl.message('Pharmacies', name: 'Pharmacies', desc: '', args: []);
  }

  /// `Clinics`
  String get Clinics {
    return Intl.message('Clinics', name: 'Clinics', desc: '', args: []);
  }

  /// `Salons`
  String get Salons {
    return Intl.message('Salons', name: 'Salons', desc: '', args: []);
  }

  /// `Select Category`
  String get SelectCategory {
    return Intl.message(
      'Select Category',
      name: 'SelectCategory',
      desc: '',
      args: [],
    );
  }

  /// `Comming Soon`
  String get CommingSoon {
    return Intl.message(
      'Comming Soon',
      name: 'CommingSoon',
      desc: '',
      args: [],
    );
  }

  /// `Select The Governorate`
  String get SelectTheGovernorate {
    return Intl.message(
      'Select The Governorate',
      name: 'SelectTheGovernorate',
      desc: '',
      args: [],
    );
  }

  /// `Search Filters`
  String get SearchFilters {
    return Intl.message(
      'Search Filters',
      name: 'SearchFilters',
      desc: '',
      args: [],
    );
  }

  /// `Offering Type`
  String get OfferingType {
    return Intl.message(
      'Offering Type',
      name: 'OfferingType',
      desc: '',
      args: [],
    );
  }

  /// `Price Range`
  String get PriceRange {
    return Intl.message('Price Range', name: 'PriceRange', desc: '', args: []);
  }

  /// `Property Types`
  String get PropertyTypes {
    return Intl.message(
      'Property Types',
      name: 'PropertyTypes',
      desc: '',
      args: [],
    );
  }

  /// `Number Of Bathrooms`
  String get NumberOfBathrooms {
    return Intl.message(
      'Number Of Bathrooms',
      name: 'NumberOfBathrooms',
      desc: '',
      args: [],
    );
  }

  /// `Number Of Bedrooms`
  String get NumberOfBedrooms {
    return Intl.message(
      'Number Of Bedrooms',
      name: 'NumberOfBedrooms',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get Status {
    return Intl.message('Status', name: 'Status', desc: '', args: []);
  }

  /// `Furnishing Status`
  String get FurnishingStatus {
    return Intl.message(
      'Furnishing Status',
      name: 'FurnishingStatus',
      desc: '',
      args: [],
    );
  }

  /// `Area`
  String get Area {
    return Intl.message('Area', name: 'Area', desc: '', args: []);
  }

  /// `Property Condition`
  String get PropertyCondition {
    return Intl.message(
      'Property Condition',
      name: 'PropertyCondition',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get Apply {
    return Intl.message('Apply', name: 'Apply', desc: '', args: []);
  }

  /// `Reset Filter`
  String get ResetFilter {
    return Intl.message(
      'Reset Filter',
      name: 'ResetFilter',
      desc: '',
      args: [],
    );
  }

  /// `Properties Near You`
  String get PropertiesNearYou {
    return Intl.message(
      'Properties Near You',
      name: 'PropertiesNearYou',
      desc: '',
      args: [],
    );
  }

  /// `Pharmacies on duty`
  String get PharmaciesOnDuty {
    return Intl.message(
      'Pharmacies on duty',
      name: 'PharmaciesOnDuty',
      desc: '',
      args: [],
    );
  }

  /// `Pharmacies Near You`
  String get PharmaciesNearYou {
    return Intl.message(
      'Pharmacies Near You',
      name: 'PharmaciesNearYou',
      desc: '',
      args: [],
    );
  }

  /// `Top-rated Clinics`
  String get TopRatedClinics {
    return Intl.message(
      'Top-rated Clinics',
      name: 'TopRatedClinics',
      desc: '',
      args: [],
    );
  }

  /// `Clinics Near You`
  String get ClinicsNearYou {
    return Intl.message(
      'Clinics Near You',
      name: 'ClinicsNearYou',
      desc: '',
      args: [],
    );
  }

  /// `Top Rated Salons`
  String get TopRatedSalons {
    return Intl.message(
      'Top Rated Salons',
      name: 'TopRatedSalons',
      desc: '',
      args: [],
    );
  }

  /// `Salons Near You`
  String get SalonsNearYou {
    return Intl.message(
      'Salons Near You',
      name: 'SalonsNearYou',
      desc: '',
      args: [],
    );
  }

  /// `Properties suitable for you`
  String get PropertiesSuitableForYou {
    return Intl.message(
      'Properties suitable for you',
      name: 'PropertiesSuitableForYou',
      desc: '',
      args: [],
    );
  }

  /// `Properties`
  String get Properties {
    return Intl.message('Properties', name: 'Properties', desc: '', args: []);
  }

  /// `Saved Items`
  String get SavedItems {
    return Intl.message('Saved Items', name: 'SavedItems', desc: '', args: []);
  }

  /// `No Saved Items yet!`
  String get NoSavedItemsYet {
    return Intl.message(
      'No Saved Items yet!',
      name: 'NoSavedItemsYet',
      desc: '',
      args: [],
    );
  }

  /// `No Items yet`
  String get NoItemsYet {
    return Intl.message('No Items yet', name: 'NoItemsYet', desc: '', args: []);
  }

  /// `Notifications`
  String get Notifications {
    return Intl.message(
      'Notifications',
      name: 'Notifications',
      desc: '',
      args: [],
    );
  }

  /// `Contact Technical Support`
  String get ContactTechnicalSupport {
    return Intl.message(
      'Contact Technical Support',
      name: 'ContactTechnicalSupport',
      desc: '',
      args: [],
    );
  }

  /// `Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book`
  String get LoremIpsumDummyText {
    return Intl.message(
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book',
      name: 'LoremIpsumDummyText',
      desc: '',
      args: [],
    );
  }

  /// `Type your message here...`
  String get TypeYourMessageHere {
    return Intl.message(
      'Type your message here...',
      name: 'TypeYourMessageHere',
      desc: '',
      args: [],
    );
  }

  /// `Notice Title`
  String get NoticeTitle {
    return Intl.message(
      'Notice Title',
      name: 'NoticeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Lorem Ipsum is simply dummy text of the printing an typ...`
  String get LoremIpsumShort {
    return Intl.message(
      'Lorem Ipsum is simply dummy text of the printing an typ...',
      name: 'LoremIpsumShort',
      desc: '',
      args: [],
    );
  }

  /// `Booking Information`
  String get BookingInformation {
    return Intl.message(
      'Booking Information',
      name: 'BookingInformation',
      desc: '',
      args: [],
    );
  }

  /// `Location Information And Selected Time`
  String get LocationInformationAndSelectedTime {
    return Intl.message(
      'Location Information And Selected Time',
      name: 'LocationInformationAndSelectedTime',
      desc: '',
      args: [],
    );
  }

  /// `Dubai Sheikh Zayed Road`
  String get DubaiSheikhZayedRoad {
    return Intl.message(
      'Dubai Sheikh Zayed Road',
      name: 'DubaiSheikhZayedRoad',
      desc: '',
      args: [],
    );
  }

  /// `Sat July 05 - 8:20 PM`
  String get SatJuly05_820PM {
    return Intl.message(
      'Sat July 05 - 8:20 PM',
      name: 'SatJuly05_820PM',
      desc: '',
      args: [],
    );
  }

  /// `Selected Service`
  String get SelectedService {
    return Intl.message(
      'Selected Service',
      name: 'SelectedService',
      desc: '',
      args: [],
    );
  }

  /// `Haircut`
  String get Haircut {
    return Intl.message('Haircut', name: 'Haircut', desc: '', args: []);
  }

  /// `Hair Styling`
  String get HairStyling {
    return Intl.message(
      'Hair Styling',
      name: 'HairStyling',
      desc: '',
      args: [],
    );
  }

  /// `Hair Coloring`
  String get HairColoring {
    return Intl.message(
      'Hair Coloring',
      name: 'HairColoring',
      desc: '',
      args: [],
    );
  }

  /// `Patient's name`
  String get PatientName {
    return Intl.message(
      'Patient\'s name',
      name: 'PatientName',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get PhoneNumber {
    return Intl.message(
      'Phone number',
      name: 'PhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Book Now`
  String get BookNow {
    return Intl.message('Book Now', name: 'BookNow', desc: '', args: []);
  }

  /// `Order Details`
  String get OrderDetails {
    return Intl.message(
      'Order Details',
      name: 'OrderDetails',
      desc: '',
      args: [],
    );
  }

  /// `Summary Order`
  String get SummaryOrder {
    return Intl.message(
      'Summary Order',
      name: 'SummaryOrder',
      desc: '',
      args: [],
    );
  }

  /// `Your Cart`
  String get YourCart {
    return Intl.message('Your Cart', name: 'YourCart', desc: '', args: []);
  }

  /// `The reservation process was\ncompleted successfully`
  String get ReservationCompletedSuccessfully {
    return Intl.message(
      'The reservation process was\ncompleted successfully',
      name: 'ReservationCompletedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get Continue {
    return Intl.message('Continue', name: 'Continue', desc: '', args: []);
  }

  /// `Your Cart Is Empty`
  String get YourCartIsEmpty {
    return Intl.message(
      'Your Cart Is Empty',
      name: 'YourCartIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Delivery information`
  String get DeliveryInformation {
    return Intl.message(
      'Delivery information',
      name: 'DeliveryInformation',
      desc: '',
      args: [],
    );
  }

  /// `Detailed address`
  String get DetailedAddress {
    return Intl.message(
      'Detailed address',
      name: 'DetailedAddress',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get Notes {
    return Intl.message('Notes', name: 'Notes', desc: '', args: []);
  }

  /// `Contact number`
  String get ContactNumber {
    return Intl.message(
      'Contact number',
      name: 'ContactNumber',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get Next {
    return Intl.message('Next', name: 'Next', desc: '', args: []);
  }

  /// `Product Named`
  String get ProductNamed {
    return Intl.message(
      'Product Named',
      name: 'ProductNamed',
      desc: '',
      args: [],
    );
  }

  /// `Individual`
  String get Individual {
    return Intl.message('Individual', name: 'Individual', desc: '', args: []);
  }

  /// `Quantity`
  String get Quantity {
    return Intl.message('Quantity', name: 'Quantity', desc: '', args: []);
  }

  /// `Total price`
  String get TotalPrice {
    return Intl.message('Total price', name: 'TotalPrice', desc: '', args: []);
  }

  /// `Price Before Taxes`
  String get PriceBeforeTaxes {
    return Intl.message(
      'Price Before Taxes',
      name: 'PriceBeforeTaxes',
      desc: '',
      args: [],
    );
  }

  /// `Taxes`
  String get Taxes {
    return Intl.message('Taxes', name: 'Taxes', desc: '', args: []);
  }

  /// `Delivery cost`
  String get DeliveryCost {
    return Intl.message(
      'Delivery cost',
      name: 'DeliveryCost',
      desc: '',
      args: [],
    );
  }

  /// `Total price`
  String get TotalPriceFinal {
    return Intl.message(
      'Total price',
      name: 'TotalPriceFinal',
      desc: '',
      args: [],
    );
  }

  /// `Detailed Address`
  String get DetailedAddressLong {
    return Intl.message(
      'Detailed Address',
      name: 'DetailedAddressLong',
      desc: '',
      args: [],
    );
  }

  /// `Lorem Ipsum is simply dummy text of the printing and typesetting industry.`
  String get LoremIpsumShortLong {
    return Intl.message(
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
      name: 'LoremIpsumShortLong',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get NotesLong {
    return Intl.message('Notes', name: 'NotesLong', desc: '', args: []);
  }

  /// `Contact number`
  String get ContactNumberLong {
    return Intl.message(
      'Contact number',
      name: 'ContactNumberLong',
      desc: '',
      args: [],
    );
  }

  /// `Order Now`
  String get OrderNow {
    return Intl.message('Order Now', name: 'OrderNow', desc: '', args: []);
  }

  /// `Search for the product`
  String get SearchForTheProduct {
    return Intl.message(
      'Search for the product',
      name: 'SearchForTheProduct',
      desc: '',
      args: [],
    );
  }

  /// `See all`
  String get SeeAll {
    return Intl.message('See all', name: 'SeeAll', desc: '', args: []);
  }

  /// `Features`
  String get Features {
    return Intl.message('Features', name: 'Features', desc: '', args: []);
  }

  /// `Show Phone Number`
  String get ShowPhoneNumber {
    return Intl.message(
      'Show Phone Number',
      name: 'ShowPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Agent Name`
  String get AgentName {
    return Intl.message('Agent Name', name: 'AgentName', desc: '', args: []);
  }

  /// `Description`
  String get Description {
    return Intl.message('Description', name: 'Description', desc: '', args: []);
  }

  /// `Contact the property owner`
  String get ContactPropertyOwner {
    return Intl.message(
      'Contact the property owner',
      name: 'ContactPropertyOwner',
      desc: '',
      args: [],
    );
  }

  /// `You can contact the property owner on the following numbers:`
  String get ContactPropertyOwnerInfo {
    return Intl.message(
      'You can contact the property owner on the following numbers:',
      name: 'ContactPropertyOwnerInfo',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get Reviews {
    return Intl.message('Reviews', name: 'Reviews', desc: '', args: []);
  }

  /// `Add Your Review`
  String get AddYourReview {
    return Intl.message(
      'Add Your Review',
      name: 'AddYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Write your review`
  String get WriteYourReview {
    return Intl.message(
      'Write your review',
      name: 'WriteYourReview',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get Add {
    return Intl.message('Add', name: 'Add', desc: '', args: []);
  }

  /// `User Name`
  String get UserName {
    return Intl.message('User Name', name: 'UserName', desc: '', args: []);
  }

  /// `Away From You`
  String get AwayFromYou {
    return Intl.message(
      'Away From You',
      name: 'AwayFromYou',
      desc: '',
      args: [],
    );
  }

  /// `km`
  String get km {
    return Intl.message('km', name: 'km', desc: '', args: []);
  }

  /// `Bedrooms:`
  String get Bedrooms {
    return Intl.message('Bedrooms:', name: 'Bedrooms', desc: '', args: []);
  }

  /// `Bathrooms`
  String get Bathrooms {
    return Intl.message('Bathrooms', name: 'Bathrooms', desc: '', args: []);
  }

  /// `From`
  String get From {
    return Intl.message('From', name: 'From', desc: '', args: []);
  }

  /// `TO`
  String get TO {
    return Intl.message('TO', name: 'TO', desc: '', args: []);
  }

  /// `No Time scheduled`
  String get NoTimeScheduled {
    return Intl.message(
      'No Time scheduled',
      name: 'NoTimeScheduled',
      desc: '',
      args: [],
    );
  }

  /// `Suggested properties for you`
  String get SuggestedPropertiesForYou {
    return Intl.message(
      'Suggested properties for you',
      name: 'SuggestedPropertiesForYou',
      desc: '',
      args: [],
    );
  }

  /// `Head & shoulders shampo`
  String get HeadAndShouldersShampo {
    return Intl.message(
      'Head & shoulders shampo',
      name: 'HeadAndShouldersShampo',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get FAQ {
    return Intl.message('FAQ', name: 'FAQ', desc: '', args: []);
  }

  /// `Here we write the text of the question ?`
  String get FaqQuestionText {
    return Intl.message(
      'Here we write the text of the question ?',
      name: 'FaqQuestionText',
      desc: '',
      args: [],
    );
  }

  /// `Activity Log`
  String get ActivityLog {
    return Intl.message(
      'Activity Log',
      name: 'ActivityLog',
      desc: '',
      args: [],
    );
  }

  /// `User name`
  String get UserNameLower {
    return Intl.message('User name', name: 'UserNameLower', desc: '', args: []);
  }

  /// `Type your message..`
  String get TypeYourMessage {
    return Intl.message(
      'Type your message..',
      name: 'TypeYourMessage',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get Message {
    return Intl.message('Message', name: 'Message', desc: '', args: []);
  }

  /// `Send`
  String get Send {
    return Intl.message('Send', name: 'Send', desc: '', args: []);
  }

  /// `Username is required`
  String get UsernameRequired {
    return Intl.message(
      'Username is required',
      name: 'UsernameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Message is required`
  String get MessageRequired {
    return Intl.message(
      'Message is required',
      name: 'MessageRequired',
      desc: '',
      args: [],
    );
  }

  /// `Need Help?`
  String get NeedHelp {
    return Intl.message('Need Help?', name: 'NeedHelp', desc: '', args: []);
  }

  /// `Personal Information`
  String get PersonalInformation {
    return Intl.message(
      'Personal Information',
      name: 'PersonalInformation',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get LogOut {
    return Intl.message('Log out', name: 'LogOut', desc: '', args: []);
  }

  /// `Edit`
  String get Edit {
    return Intl.message('Edit', name: 'Edit', desc: '', args: []);
  }

  /// `Change Password`
  String get ChangePassword {
    return Intl.message(
      'Change Password',
      name: 'ChangePassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get NewPassword {
    return Intl.message(
      'New Password',
      name: 'NewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get ConfirmNewPassword {
    return Intl.message(
      'Confirm new password',
      name: 'ConfirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password is required`
  String get NewPasswordRequired {
    return Intl.message(
      'New Password is required',
      name: 'NewPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password is required`
  String get ConfirmNewPasswordRequired {
    return Intl.message(
      'Confirm New Password is required',
      name: 'ConfirmNewPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `No Agnets yet!`
  String get NoAgentsYet {
    return Intl.message(
      'No Agnets yet!',
      name: 'NoAgentsYet',
      desc: '',
      args: [],
    );
  }

  /// `For Sale:`
  String get ForSale {
    return Intl.message('For Sale:', name: 'ForSale', desc: '', args: []);
  }

  /// `For Rent :`
  String get ForRent {
    return Intl.message('For Rent :', name: 'ForRent', desc: '', args: []);
  }

  /// `Company name`
  String get CompanyName {
    return Intl.message(
      'Company name',
      name: 'CompanyName',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get Address {
    return Intl.message('Address', name: 'Address', desc: '', args: []);
  }

  /// `About Company name`
  String get AboutCompanyName {
    return Intl.message(
      'About Company name',
      name: 'AboutCompanyName',
      desc: '',
      args: [],
    );
  }

  /// `Company properties`
  String get CompanyProperties {
    return Intl.message(
      'Company properties',
      name: 'CompanyProperties',
      desc: '',
      args: [],
    );
  }

  /// `Agents`
  String get Agents {
    return Intl.message('Agents', name: 'Agents', desc: '', args: []);
  }

  /// `Broker information`
  String get BrokerInformation {
    return Intl.message(
      'Broker information',
      name: 'BrokerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Popular Searches`
  String get PopularSearches {
    return Intl.message(
      'Popular Searches',
      name: 'PopularSearches',
      desc: '',
      args: [],
    );
  }

  /// `No Popular Search yet!`
  String get NoPopularSearchYet {
    return Intl.message(
      'No Popular Search yet!',
      name: 'NoPopularSearchYet',
      desc: '',
      args: [],
    );
  }

  /// `Latest Search`
  String get LatestSearch {
    return Intl.message(
      'Latest Search',
      name: 'LatestSearch',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get EnterNewPassword {
    return Intl.message(
      'Enter new password',
      name: 'EnterNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password*`
  String get PasswordStar {
    return Intl.message('Password*', name: 'PasswordStar', desc: '', args: []);
  }

  /// `Confirm Password*`
  String get ConfirmPasswordStar {
    return Intl.message(
      'Confirm Password*',
      name: 'ConfirmPasswordStar',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get Confirm {
    return Intl.message('Confirm', name: 'Confirm', desc: '', args: []);
  }

  /// `Find Your Next Home`
  String get FindYourNextHome {
    return Intl.message(
      'Find Your Next Home',
      name: 'FindYourNextHome',
      desc: '',
      args: [],
    );
  }

  /// `Explore A Wide Range Of Properties Tailored To\nYour Needs, And Buy Your Future Home With\nConfidence And Convenience All In One Place`
  String get FindYourNextHomeDesc {
    return Intl.message(
      'Explore A Wide Range Of Properties Tailored To\nYour Needs, And Buy Your Future Home With\nConfidence And Convenience All In One Place',
      name: 'FindYourNextHomeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Medicine At Your Doorstep`
  String get MedicineAtYourDoorstep {
    return Intl.message(
      'Medicine At Your Doorstep',
      name: 'MedicineAtYourDoorstep',
      desc: '',
      args: [],
    );
  }

  /// `Quickly Order Your Medications And Daily Health\nProducts From Trusted Pharmacies Nearby,\nGet Them Delivered Right To Your Door`
  String get MedicineAtYourDoorstepDesc {
    return Intl.message(
      'Quickly Order Your Medications And Daily Health\nProducts From Trusted Pharmacies Nearby,\nGet Them Delivered Right To Your Door',
      name: 'MedicineAtYourDoorstepDesc',
      desc: '',
      args: [],
    );
  }

  /// `Book Your Doctor In Seconds`
  String get BookYourDoctorInSeconds {
    return Intl.message(
      'Book Your Doctor In Seconds',
      name: 'BookYourDoctorInSeconds',
      desc: '',
      args: [],
    );
  }

  /// `Find Top-rated Doctors And Clinics In Your Area\nView Available Times, And Schedule Your\nAppointment Easily All Without Making A\nSingle Call.`
  String get BookYourDoctorInSecondsDesc {
    return Intl.message(
      'Find Top-rated Doctors And Clinics In Your Area\nView Available Times, And Schedule Your\nAppointment Easily All Without Making A\nSingle Call.',
      name: 'BookYourDoctorInSecondsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Beauty, Just A Tap Away`
  String get BeautyJustATapAway {
    return Intl.message(
      'Beauty, Just A Tap Away',
      name: 'BeautyJustATapAway',
      desc: '',
      args: [],
    );
  }

  /// `Discover The Best Beauty Salons Near You, Check\nServices And Prices, And Book Your Perfect Self\nCare Session Whenever It Suits You`
  String get BeautyJustATapAwayDesc {
    return Intl.message(
      'Discover The Best Beauty Salons Near You, Check\nServices And Prices, And Book Your Perfect Self\nCare Session Whenever It Suits You',
      name: 'BeautyJustATapAwayDesc',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get GetStarted {
    return Intl.message('Get Started', name: 'GetStarted', desc: '', args: []);
  }

  /// `Don't have an account ? `
  String get DontHaveAccount {
    return Intl.message(
      'Don\'t have an account ? ',
      name: 'DontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account ? `
  String get AlreadyHaveAccount {
    return Intl.message(
      'Already have an account ? ',
      name: 'AlreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Register Now`
  String get RegisterNow {
    return Intl.message(
      'Register Now',
      name: 'RegisterNow',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get Login {
    return Intl.message('Login', name: 'Login', desc: '', args: []);
  }

  /// `Log In To Your Account`
  String get LogInToYourAccount {
    return Intl.message(
      'Log In To Your Account',
      name: 'LogInToYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get Email {
    return Intl.message('Email', name: 'Email', desc: '', args: []);
  }

  /// `Enter your email`
  String get EnterYourEmail {
    return Intl.message(
      'Enter your email',
      name: 'EnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get Password {
    return Intl.message('Password', name: 'Password', desc: '', args: []);
  }

  /// `Enter your password`
  String get EnterYourPassword {
    return Intl.message(
      'Enter your password',
      name: 'EnterYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get EmailRequired {
    return Intl.message(
      'Email is required',
      name: 'EmailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password ?`
  String get ForgotPassword {
    return Intl.message(
      'Forgot Password ?',
      name: 'ForgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password is required`
  String get ConfirmPasswordRequired {
    return Intl.message(
      'Confirm Password is required',
      name: 'ConfirmPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get CreateAccount {
    return Intl.message(
      'Create Account',
      name: 'CreateAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter your mobile number`
  String get EnterYourMobileNumber {
    return Intl.message(
      'Enter your mobile number',
      name: 'EnterYourMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get MobileNumber {
    return Intl.message(
      'Mobile Number',
      name: 'MobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Enter your full name`
  String get EnterYourFullName {
    return Intl.message(
      'Enter your full name',
      name: 'EnterYourFullName',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get FullName {
    return Intl.message('Full Name', name: 'FullName', desc: '', args: []);
  }

  /// `Confirm Password`
  String get ConfirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'ConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your city`
  String get EnterYourCity {
    return Intl.message(
      'Enter your city',
      name: 'EnterYourCity',
      desc: '',
      args: [],
    );
  }

  /// `City`
  String get City {
    return Intl.message('City', name: 'City', desc: '', args: []);
  }

  /// `Mobile number is required`
  String get MobileNumberRequired {
    return Intl.message(
      'Mobile number is required',
      name: 'MobileNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `Full Name is required`
  String get FullNameRequired {
    return Intl.message(
      'Full Name is required',
      name: 'FullNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get PasswordRequired {
    return Intl.message(
      'Password is required',
      name: 'PasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Passwords don't match`
  String get PasswordsDontMatch {
    return Intl.message(
      'Passwords don\'t match',
      name: 'PasswordsDontMatch',
      desc: '',
      args: [],
    );
  }

  /// `City is required`
  String get CityRequired {
    return Intl.message(
      'City is required',
      name: 'CityRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please Check Your Email`
  String get PleaseCheckYourEmail {
    return Intl.message(
      'Please Check Your Email',
      name: 'PleaseCheckYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Enter the verification code we just sent to your email `
  String get EnterVerificationCode {
    return Intl.message(
      'Enter the verification code we just sent to your email ',
      name: 'EnterVerificationCode',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get Verification {
    return Intl.message(
      'Verification',
      name: 'Verification',
      desc: '',
      args: [],
    );
  }

  /// `Please Fill the fields`
  String get PleaseFillFields {
    return Intl.message(
      'Please Fill the fields',
      name: 'PleaseFillFields',
      desc: '',
      args: [],
    );
  }

  /// `Light`
  String get Light {
    return Intl.message('Light', name: 'Light', desc: '', args: []);
  }

  /// `Dark`
  String get Dark {
    return Intl.message('Dark', name: 'Dark', desc: '', args: []);
  }

  /// `You Will Earn`
  String get YouWillEarn {
    return Intl.message(
      'You Will Earn',
      name: 'YouWillEarn',
      desc: '',
      args: [],
    );
  }

  /// `50 Point`
  String get FiftyPoint {
    return Intl.message('50 Point', name: 'FiftyPoint', desc: '', args: []);
  }

  /// `Waiting Time`
  String get WaitingTime {
    return Intl.message(
      'Waiting Time',
      name: 'WaitingTime',
      desc: '',
      args: [],
    );
  }

  /// `15 Minute`
  String get FifteenMinute {
    return Intl.message('15 Minute', name: 'FifteenMinute', desc: '', args: []);
  }

  /// `Choose Your Appointment`
  String get ChooseYourAppointment {
    return Intl.message(
      'Choose Your Appointment',
      name: 'ChooseYourAppointment',
      desc: '',
      args: [],
    );
  }

  /// `Mars`
  String get Mars {
    return Intl.message('Mars', name: 'Mars', desc: '', args: []);
  }

  /// `Select a time from the available times`
  String get SelectTimeFromAvailableTimes {
    return Intl.message(
      'Select a time from the available times',
      name: 'SelectTimeFromAvailableTimes',
      desc: '',
      args: [],
    );
  }

  /// `Search...`
  String get Search {
    return Intl.message('Search...', name: 'Search', desc: '', args: []);
  }

  /// `Home`
  String get Home {
    return Intl.message('Home', name: 'Home', desc: '', args: []);
  }

  /// `Save`
  String get Save {
    return Intl.message('Save', name: 'Save', desc: '', args: []);
  }

  /// `Profile`
  String get Profile {
    return Intl.message('Profile', name: 'Profile', desc: '', args: []);
  }

  /// `Find What You Want`
  String get FindWhatYouWant {
    return Intl.message(
      'Find What You Want',
      name: 'FindWhatYouWant',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get Success {
    return Intl.message('Success', name: 'Success', desc: '', args: []);
  }

  /// `Error`
  String get Error {
    return Intl.message('Error', name: 'Error', desc: '', args: []);
  }

  /// `Consultation Cost`
  String get ConsultationCost {
    return Intl.message(
      'Consultation Cost',
      name: 'ConsultationCost',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Languages`
  String get Languages {
    return Intl.message('Languages', name: 'Languages', desc: '', args: []);
  }

  /// `Color system`
  String get colorsystem {
    return Intl.message(
      'Color system',
      name: 'colorsystem',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkmode {
    return Intl.message('Dark Mode', name: 'darkmode', desc: '', args: []);
  }

  /// `Light Mode`
  String get lightmode {
    return Intl.message('Light Mode', name: 'lightmode', desc: '', args: []);
  }

  /// `Change Language`
  String get changeLang {
    return Intl.message(
      'Change Language',
      name: 'changeLang',
      desc: '',
      args: [],
    );
  }

  /// `Warning: Changing the language requires restarting the app`
  String get changeLangAlert {
    return Intl.message(
      'Warning: Changing the language requires restarting the app',
      name: 'changeLangAlert',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get Cancel {
    return Intl.message('Cancel', name: 'Cancel', desc: '', args: []);
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `No location`
  String get noLocation {
    return Intl.message('No location', name: 'noLocation', desc: '', args: []);
  }

  /// `No address`
  String get noAddress {
    return Intl.message('No address', name: 'noAddress', desc: '', args: []);
  }

  /// `Undefined`
  String get undefined {
    return Intl.message('Undefined', name: 'undefined', desc: '', args: []);
  }

  /// `m^2`
  String get meter {
    return Intl.message('m^2', name: 'meter', desc: '', args: []);
  }

  /// `Published at`
  String get PublishedAt {
    return Intl.message(
      'Published at',
      name: 'PublishedAt',
      desc: '',
      args: [],
    );
  }

  /// `Whatsapp`
  String get whatsapp {
    return Intl.message('Whatsapp', name: 'whatsapp', desc: '', args: []);
  }

  /// `Call`
  String get call {
    return Intl.message('Call', name: 'call', desc: '', args: []);
  }

  /// `No Latest Searches yet!`
  String get NoLatestSearch {
    return Intl.message(
      'No Latest Searches yet!',
      name: 'NoLatestSearch',
      desc: '',
      args: [],
    );
  }

  /// `No Popular Searches yet!`
  String get NoPopularSearch {
    return Intl.message(
      'No Popular Searches yet!',
      name: 'NoPopularSearch',
      desc: '',
      args: [],
    );
  }

  /// `No Items found!`
  String get NoItemsfound {
    return Intl.message(
      'No Items found!',
      name: 'NoItemsfound',
      desc: '',
      args: [],
    );
  }

  /// `Choose service type`
  String get chooseservicestype {
    return Intl.message(
      'Choose service type',
      name: 'chooseservicestype',
      desc: '',
      args: [],
    );
  }

  /// `Choose visit type`
  String get choosevisittype {
    return Intl.message(
      'Choose visit type',
      name: 'choosevisittype',
      desc: '',
      args: [],
    );
  }

  /// `homeVisit`
  String get homeVisit {
    return Intl.message('homeVisit', name: 'homeVisit', desc: '', args: []);
  }

  /// `Go to Salon`
  String get GotoSalon {
    return Intl.message('Go to Salon', name: 'GotoSalon', desc: '', args: []);
  }

  /// `Booked`
  String get Booked {
    return Intl.message('Booked', name: 'Booked', desc: '', args: []);
  }

  /// `Selected Service type`
  String get selected_services_types {
    return Intl.message(
      'Selected Service type',
      name: 'selected_services_types',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `Selected Day`
  String get selected_day {
    return Intl.message(
      'Selected Day',
      name: 'selected_day',
      desc: '',
      args: [],
    );
  }

  /// `Appointment is required`
  String get appointment_is_required {
    return Intl.message(
      'Appointment is required',
      name: 'appointment_is_required',
      desc: '',
      args: [],
    );
  }

  /// `Booking details`
  String get bookingDetails {
    return Intl.message(
      'Booking details',
      name: 'bookingDetails',
      desc: '',
      args: [],
    );
  }

  /// `Phone number`
  String get phoneNumber {
    return Intl.message(
      'Phone number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Traveler Information`
  String get travelerInformation {
    return Intl.message(
      'Traveler Information',
      name: 'travelerInformation',
      desc: '',
      args: [],
    );
  }

  /// `First Traveler`
  String get firstTraveler {
    return Intl.message(
      'First Traveler',
      name: 'firstTraveler',
      desc: '',
      args: [],
    );
  }

  /// `Reserved seat numbers`
  String get reservedSeatNumbers {
    return Intl.message(
      'Reserved seat numbers',
      name: 'reservedSeatNumbers',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get from {
    return Intl.message('From', name: 'from', desc: '', args: []);
  }

  /// `To`
  String get to {
    return Intl.message('To', name: 'to', desc: '', args: []);
  }

  /// `Pullman Garage`
  String get pullmanGarage {
    return Intl.message(
      'Pullman Garage',
      name: 'pullmanGarage',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message('Completed', name: 'completed', desc: '', args: []);
  }

  /// `Available seats`
  String get availableSeats {
    return Intl.message(
      'Available seats',
      name: 'availableSeats',
      desc: '',
      args: [],
    );
  }

  /// `Reserved Seats`
  String get reservedSeats {
    return Intl.message(
      'Reserved Seats',
      name: 'reservedSeats',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get available {
    return Intl.message('Available', name: 'available', desc: '', args: []);
  }

  /// `Booked`
  String get booked {
    return Intl.message('Booked', name: 'booked', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Book Now`
  String get bookNow {
    return Intl.message('Book Now', name: 'bookNow', desc: '', args: []);
  }

  /// `Personal Information of travelers`
  String get personalInformationTravelers {
    return Intl.message(
      'Personal Information of travelers',
      name: 'personalInformationTravelers',
      desc: '',
      args: [],
    );
  }

  /// `Trip suitable for you`
  String get tripSuitableForYou {
    return Intl.message(
      'Trip suitable for you',
      name: 'tripSuitableForYou',
      desc: '',
      args: [],
    );
  }

  /// `Find Your Next Trip`
  String get findYourNextTrip {
    return Intl.message(
      'Find Your Next Trip',
      name: 'findYourNextTrip',
      desc: '',
      args: [],
    );
  }

  /// `Properties`
  String get properties {
    return Intl.message('Properties', name: 'properties', desc: '', args: []);
  }

  /// `Transportation`
  String get transport {
    return Intl.message(
      'Transportation',
      name: 'transport',
      desc: '',
      args: [],
    );
  }

  /// `Bus`
  String get bus {
    return Intl.message('Bus', name: 'bus', desc: '', args: []);
  }

  /// `Select the starting governorate`
  String get selectStartingGovernorate {
    return Intl.message(
      'Select the starting governorate',
      name: 'selectStartingGovernorate',
      desc: '',
      args: [],
    );
  }

  /// `Select the destination governorate`
  String get selectDestinationGovernorate {
    return Intl.message(
      'Select the destination governorate',
      name: 'selectDestinationGovernorate',
      desc: '',
      args: [],
    );
  }

  /// `Trip Date`
  String get tripDate {
    return Intl.message('Trip Date', name: 'tripDate', desc: '', args: []);
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message('Select Date', name: 'selectDate', desc: '', args: []);
  }

  /// `Travelers`
  String get travelers {
    return Intl.message('Travelers', name: 'travelers', desc: '', args: []);
  }

  /// `Select number of travelers`
  String get selectNumberOfTravelers {
    return Intl.message(
      'Select number of travelers',
      name: 'selectNumberOfTravelers',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Booking successful`
  String get bookingSuccessful {
    return Intl.message(
      'Booking successful',
      name: 'bookingSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `One Of Our Agents Will Visit You To Collect The Funds`
  String get oneOfOurAgentsWillVisitYou {
    return Intl.message(
      'One Of Our Agents Will Visit You To Collect The Funds',
      name: 'oneOfOurAgentsWillVisitYou',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get contin {
    return Intl.message('Continue', name: 'contin', desc: '', args: []);
  }

  /// `Selected`
  String get selected {
    return Intl.message('Selected', name: 'selected', desc: '', args: []);
  }

  /// `Private Car`
  String get PrivateCar {
    return Intl.message('Private Car', name: 'PrivateCar', desc: '', args: []);
  }

  /// `Select Currency`
  String get select_currency {
    return Intl.message(
      'Select Currency',
      name: 'select_currency',
      desc: '',
      args: [],
    );
  }

  /// `Negotiable`
  String get negotiable {
    return Intl.message('Negotiable', name: 'negotiable', desc: '', args: []);
  }

  /// `No Trips yet!`
  String get no_trips_yet {
    return Intl.message(
      'No Trips yet!',
      name: 'no_trips_yet',
      desc: '',
      args: [],
    );
  }

  /// `Request Price`
  String get price_not_announced {
    return Intl.message(
      'Request Price',
      name: 'price_not_announced',
      desc: '',
      args: [],
    );
  }

  /// `one way`
  String get oneWay {
    return Intl.message('one way', name: 'oneWay', desc: '', args: []);
  }

  /// `round trip`
  String get roundTrip {
    return Intl.message('round trip', name: 'roundTrip', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Update Required`
  String get update_required {
    return Intl.message(
      'Update Required',
      name: 'update_required',
      desc: '',
      args: [],
    );
  }

  /// `A newer version of the app is available.\nPlease update the app.`
  String get update_text {
    return Intl.message(
      'A newer version of the app is available.\nPlease update the app.',
      name: 'update_text',
      desc: '',
      args: [],
    );
  }

  /// `Hi, i am interested in this property`
  String get whastapp_message {
    return Intl.message(
      'Hi, i am interested in this property',
      name: 'whastapp_message',
      desc: '',
      args: [],
    );
  }

  /// `No salons yet!`
  String get no_salons {
    return Intl.message(
      'No salons yet!',
      name: 'no_salons',
      desc: '',
      args: [],
    );
  }

  /// `Appointments`
  String get appointments {
    return Intl.message(
      'Appointments',
      name: 'appointments',
      desc: '',
      args: [],
    );
  }

  /// `No appointments yet`
  String get no_appointments {
    return Intl.message(
      'No appointments yet',
      name: 'no_appointments',
      desc: '',
      args: [],
    );
  }

  /// `Declined`
  String get declined {
    return Intl.message('Declined', name: 'declined', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Cancel appointment?`
  String get cancel_appointment {
    return Intl.message(
      'Cancel appointment?',
      name: 'cancel_appointment',
      desc: '',
      args: [],
    );
  }

  /// `This action cannot be undone.`
  String get this_action_cannot_be_undone {
    return Intl.message(
      'This action cannot be undone.',
      name: 'this_action_cannot_be_undone',
      desc: '',
      args: [],
    );
  }

  /// `The appointment has been canceled successfully.`
  String get appointment_canceled_successfully {
    return Intl.message(
      'The appointment has been canceled successfully.',
      name: 'appointment_canceled_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Cars`
  String get cars {
    return Intl.message('Cars', name: 'cars', desc: '', args: []);
  }

  /// `Recommended for you`
  String get recommended_for_you {
    return Intl.message(
      'Recommended for you',
      name: 'recommended_for_you',
      desc: '',
      args: [],
    );
  }

  /// `Just Listed`
  String get just_list {
    return Intl.message('Just Listed', name: 'just_list', desc: '', args: []);
  }

  /// `Specifications`
  String get specifications {
    return Intl.message(
      'Specifications',
      name: 'specifications',
      desc: '',
      args: [],
    );
  }

  /// `Product name`
  String get ProductName {
    return Intl.message(
      'Product name',
      name: 'ProductName',
      desc: '',
      args: [],
    );
  }

  /// `Individual price`
  String get IndividualPrice {
    return Intl.message(
      'Individual price',
      name: 'IndividualPrice',
      desc: '',
      args: [],
    );
  }

  /// `Product Reviews and Ratings`
  String get ProductReviewsAndRatings {
    return Intl.message(
      'Product Reviews and Ratings',
      name: 'ProductReviewsAndRatings',
      desc: '',
      args: [],
    );
  }

  /// `The name of the Clinic is written here`
  String get ClinicNamePlaceholder {
    return Intl.message(
      'The name of the Clinic is written here',
      name: 'ClinicNamePlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `View reviews`
  String get ViewReviews {
    return Intl.message(
      'View reviews',
      name: 'ViewReviews',
      desc: '',
      args: [],
    );
  }

  /// `products`
  String get CosmeticProducts {
    return Intl.message(
      'products',
      name: 'CosmeticProducts',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get Price {
    return Intl.message('Price', name: 'Price', desc: '', args: []);
  }

  /// `Required quantity`
  String get RequiredQuantity {
    return Intl.message(
      'Required quantity',
      name: 'RequiredQuantity',
      desc: '',
      args: [],
    );
  }

  /// `Pharmacies list is empty`
  String get pharmaciesIsEmpty {
    return Intl.message(
      'Pharmacies list is empty',
      name: 'pharmaciesIsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Product requires prescription`
  String get productRequiresPrescription {
    return Intl.message(
      'Product requires prescription',
      name: 'productRequiresPrescription',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Street`
  String get street {
    return Intl.message('Street', name: 'street', desc: '', args: []);
  }

  /// `Required prescription image`
  String get requiredPrescriptionImage {
    return Intl.message(
      'Required prescription image',
      name: 'requiredPrescriptionImage',
      desc: '',
      args: [],
    );
  }

  /// `Upload image`
  String get uploadImage {
    return Intl.message(
      'Upload image',
      name: 'uploadImage',
      desc: '',
      args: [],
    );
  }

  /// `Image uploaded`
  String get imageUploaded {
    return Intl.message(
      'Image uploaded',
      name: 'imageUploaded',
      desc: '',
      args: [],
    );
  }

  /// `Please upload prescription image`
  String get pleaseUploadPrescriptionImage {
    return Intl.message(
      'Please upload prescription image',
      name: 'pleaseUploadPrescriptionImage',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading {
    return Intl.message('Loading...', name: 'loading', desc: '', args: []);
  }

  /// `Products price`
  String get productsPrice {
    return Intl.message(
      'Products price',
      name: 'productsPrice',
      desc: '',
      args: [],
    );
  }

  /// `Taxes`
  String get taxes {
    return Intl.message('Taxes', name: 'taxes', desc: '', args: []);
  }

  /// `Please do not leave any field empty`
  String get pleaseDontLeaveAnyFieldEmpty {
    return Intl.message(
      'Please do not leave any field empty',
      name: 'pleaseDontLeaveAnyFieldEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Clinic Nurses`
  String get ClinicNurses {
    return Intl.message(
      'Clinic Nurses',
      name: 'ClinicNurses',
      desc: '',
      args: [],
    );
  }

  /// `Clinic Type`
  String get ClinicType {
    return Intl.message('Clinic Type', name: 'ClinicType', desc: '', args: []);
  }

  /// `Clinic Doctors`
  String get ClinicDoctors {
    return Intl.message(
      'Clinic Doctors',
      name: 'ClinicDoctors',
      desc: '',
      args: [],
    );
  }

  /// `Top-rated Clinics`
  String get TopRatedClinicsWidgets {
    return Intl.message(
      'Top-rated Clinics',
      name: 'TopRatedClinicsWidgets',
      desc: '',
      args: [],
    );
  }

  /// `Choose the day you want to book`
  String get ChooseTheDayYouWantToBook {
    return Intl.message(
      'Choose the day you want to book',
      name: 'ChooseTheDayYouWantToBook',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get Duration {
    return Intl.message('Duration', name: 'Duration', desc: '', args: []);
  }

  /// `hrs`
  String get hrs {
    return Intl.message('hrs', name: 'hrs', desc: '', args: []);
  }

  /// `Stop`
  String get Stop {
    return Intl.message('Stop', name: 'Stop', desc: '', args: []);
  }

  /// `Services`
  String get Services {
    return Intl.message('Services', name: 'Services', desc: '', args: []);
  }

  /// `Paid`
  String get Paid {
    return Intl.message('Paid', name: 'Paid', desc: '', args: []);
  }

  /// `Unpaid`
  String get Unpaid {
    return Intl.message('Unpaid', name: 'Unpaid', desc: '', args: []);
  }

  /// `Show mobile number`
  String get ShowMobileNumber {
    return Intl.message(
      'Show mobile number',
      name: 'ShowMobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `WhatsApp`
  String get WhatsApp {
    return Intl.message('WhatsApp', name: 'WhatsApp', desc: '', args: []);
  }

  /// `Location on the map`
  String get LocationOnTheMap {
    return Intl.message(
      'Location on the map',
      name: 'LocationOnTheMap',
      desc: '',
      args: [],
    );
  }

  /// `All information must be filled`
  String get mustFillAllInformation {
    return Intl.message(
      'All information must be filled',
      name: 'mustFillAllInformation',
      desc: '',
      args: [],
    );
  }

  /// `Seller information`
  String get seller_information {
    return Intl.message(
      'Seller information',
      name: 'seller_information',
      desc: '',
      args: [],
    );
  }

  /// `Mileage`
  String get mileage {
    return Intl.message('Mileage', name: 'mileage', desc: '', args: []);
  }

  /// `Colors`
  String get colors {
    return Intl.message('Colors', name: 'colors', desc: '', args: []);
  }

  /// `Body Types`
  String get body_types {
    return Intl.message('Body Types', name: 'body_types', desc: '', args: []);
  }

  /// `Fuel Types`
  String get fuel_types {
    return Intl.message('Fuel Types', name: 'fuel_types', desc: '', args: []);
  }

  /// `Transmission`
  String get transmission {
    return Intl.message(
      'Transmission',
      name: 'transmission',
      desc: '',
      args: [],
    );
  }

  /// `Models`
  String get models {
    return Intl.message('Models', name: 'models', desc: '', args: []);
  }

  /// `Brands`
  String get brands {
    return Intl.message('Brands', name: 'brands', desc: '', args: []);
  }

  /// `Get the best offer and buy your dream car`
  String get get_your_dream_car {
    return Intl.message(
      'Get the best offer and buy your dream car',
      name: 'get_your_dream_car',
      desc: '',
      args: [],
    );
  }

  /// `Buy your car in minutes`
  String get buy_your_car_in_minutes {
    return Intl.message(
      'Buy your car in minutes',
      name: 'buy_your_car_in_minutes',
      desc: '',
      args: [],
    );
  }

  /// `No Cars yet!`
  String get no_Cars_yet {
    return Intl.message(
      'No Cars yet!',
      name: 'no_Cars_yet',
      desc: '',
      args: [],
    );
  }

  /// `Sedan`
  String get sedan {
    return Intl.message('Sedan', name: 'sedan', desc: '', args: []);
  }

  /// `Truck`
  String get truck {
    return Intl.message('Truck', name: 'truck', desc: '', args: []);
  }

  /// `Gasoline`
  String get gasoline {
    return Intl.message('Gasoline', name: 'gasoline', desc: '', args: []);
  }

  /// `Hybrid`
  String get hybrid {
    return Intl.message('Hybrid', name: 'hybrid', desc: '', args: []);
  }

  /// `Automatic`
  String get automatic {
    return Intl.message('Automatic', name: 'automatic', desc: '', args: []);
  }

  /// `Manual`
  String get manual {
    return Intl.message('Manual', name: 'manual', desc: '', args: []);
  }

  /// `Healthcare`
  String get healthcare {
    return Intl.message('Healthcare', name: 'healthcare', desc: '', args: []);
  }

  /// `Doctors`
  String get Doctors {
    return Intl.message('Doctors', name: 'Doctors', desc: '', args: []);
  }

  /// `Nurses`
  String get Nurses {
    return Intl.message('Nurses', name: 'Nurses', desc: '', args: []);
  }

  /// `No reviews yet!`
  String get noreviewsyet {
    return Intl.message(
      'No reviews yet!',
      name: 'noreviewsyet',
      desc: '',
      args: [],
    );
  }

  /// `Your rating`
  String get your_rating {
    return Intl.message('Your rating', name: 'your_rating', desc: '', args: []);
  }

  /// `Leave a review`
  String get leave_a_review {
    return Intl.message(
      'Leave a review',
      name: 'leave_a_review',
      desc: '',
      args: [],
    );
  }

  /// `Please select a rating from 1 to 5.`
  String get please_select_a_rating_from {
    return Intl.message(
      'Please select a rating from 1 to 5.',
      name: 'please_select_a_rating_from',
      desc: '',
      args: [],
    );
  }

  /// `Please write your review text.`
  String get please_write_your_review_text {
    return Intl.message(
      'Please write your review text.',
      name: 'please_write_your_review_text',
      desc: '',
      args: [],
    );
  }

  /// `Average reviews`
  String get avg_reviews {
    return Intl.message(
      'Average reviews',
      name: 'avg_reviews',
      desc: '',
      args: [],
    );
  }

  /// `See Less`
  String get seeless {
    return Intl.message('See Less', name: 'seeless', desc: '', args: []);
  }

  /// `Find the home services you're looking for`
  String get find_the_home_services_you_looking {
    return Intl.message(
      'Find the home services you\'re looking for',
      name: 'find_the_home_services_you_looking',
      desc: '',
      args: [],
    );
  }

  /// `Home Services`
  String get home_services {
    return Intl.message(
      'Home Services',
      name: 'home_services',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `Suggested Items`
  String get suggested_items {
    return Intl.message(
      'Suggested Items',
      name: 'suggested_items',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Availability`
  String get availability {
    return Intl.message(
      'Availability',
      name: 'availability',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get rating {
    return Intl.message('Rating', name: 'rating', desc: '', args: []);
  }

  /// `Choose categories`
  String get choose_categoires {
    return Intl.message(
      'Choose categories',
      name: 'choose_categoires',
      desc: '',
      args: [],
    );
  }

  /// `Address is required`
  String get address_is_required {
    return Intl.message(
      'Address is required',
      name: 'address_is_required',
      desc: '',
      args: [],
    );
  }

  /// `Phone number is required`
  String get phone_number_is_required {
    return Intl.message(
      'Phone number is required',
      name: 'phone_number_is_required',
      desc: '',
      args: [],
    );
  }

  /// `Request added successfully`
  String get request_added_successfully {
    return Intl.message(
      'Request added successfully',
      name: 'request_added_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Service Type`
  String get service_type {
    return Intl.message(
      'Service Type',
      name: 'service_type',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get full_name {
    return Intl.message('Full Name', name: 'full_name', desc: '', args: []);
  }

  /// `Company Name`
  String get company_name {
    return Intl.message(
      'Company Name',
      name: 'company_name',
      desc: '',
      args: [],
    );
  }

  /// `Please fill all fields`
  String get please_fill_all_fields {
    return Intl.message(
      'Please fill all fields',
      name: 'please_fill_all_fields',
      desc: '',
      args: [],
    );
  }

  /// `Please choose city & category`
  String get please_choose_city_category {
    return Intl.message(
      'Please choose city & category',
      name: 'please_choose_city_category',
      desc: '',
      args: [],
    );
  }

  /// `Not defined`
  String get not_defined {
    return Intl.message('Not defined', name: 'not_defined', desc: '', args: []);
  }

  /// `Please click the filter box to select a category first`
  String get press_filter_first {
    return Intl.message(
      'Please click the filter box to select a category first',
      name: 'press_filter_first',
      desc: '',
      args: [],
    );
  }

  /// `See All Cars`
  String get see_all_cars {
    return Intl.message(
      'See All Cars',
      name: 'see_all_cars',
      desc: '',
      args: [],
    );
  }

  /// `See All Healthcare`
  String get see_all_healthcare {
    return Intl.message(
      'See All Healthcare',
      name: 'see_all_healthcare',
      desc: '',
      args: [],
    );
  }

  /// `Search for anything...`
  String get search_for_anything {
    return Intl.message(
      'Search for anything...',
      name: 'search_for_anything',
      desc: '',
      args: [],
    );
  }

  /// `Provider Information`
  String get providerInformation {
    return Intl.message(
      'Provider Information',
      name: 'providerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Trending Now`
  String get trendingNow {
    return Intl.message(
      'Trending Now',
      name: 'trendingNow',
      desc: '',
      args: [],
    );
  }

  /// `Browse Categories`
  String get browseCategories {
    return Intl.message(
      'Browse Categories',
      name: 'browseCategories',
      desc: '',
      args: [],
    );
  }

  /// `See All Cars`
  String get seeAllCars {
    return Intl.message('See All Cars', name: 'seeAllCars', desc: '', args: []);
  }

  /// `See All Salons`
  String get seeAllSalons {
    return Intl.message(
      'See All Salons',
      name: 'seeAllSalons',
      desc: '',
      args: [],
    );
  }

  /// `See All Properties`
  String get seeAllProperties {
    return Intl.message(
      'See All Properties',
      name: 'seeAllProperties',
      desc: '',
      args: [],
    );
  }

  /// `Unselect`
  String get unselect {
    return Intl.message('Unselect', name: 'unselect', desc: '', args: []);
  }

  /// `select`
  String get select {
    return Intl.message('select', name: 'select', desc: '', args: []);
  }

  /// `ads`
  String get ads {
    return Intl.message('ads', name: 'ads', desc: '', args: []);
  }

  /// `products`
  String get products {
    return Intl.message('products', name: 'products', desc: '', args: []);
  }

  /// `min`
  String get min {
    return Intl.message('min', name: 'min', desc: '', args: []);
  }

  /// `closed`
  String get closed {
    return Intl.message('closed', name: 'closed', desc: '', args: []);
  }

  /// `No Reviews`
  String get NoReviews {
    return Intl.message('No Reviews', name: 'NoReviews', desc: '', args: []);
  }

  /// `Pharmacy rate`
  String get PharmacyRate {
    return Intl.message(
      'Pharmacy rate',
      name: 'PharmacyRate',
      desc: '',
      args: [],
    );
  }

  /// `Clinic rate`
  String get ClinicRate {
    return Intl.message('Clinic rate', name: 'ClinicRate', desc: '', args: []);
  }

  /// `Doctor rate`
  String get DoctorRate {
    return Intl.message('Doctor rate', name: 'DoctorRate', desc: '', args: []);
  }

  /// `Find your next home`
  String get on1Title {
    return Intl.message(
      'Find your next home',
      name: 'on1Title',
      desc: '',
      args: [],
    );
  }

  /// `Drive Your Dream Car`
  String get on2Title {
    return Intl.message(
      'Drive Your Dream Car',
      name: 'on2Title',
      desc: '',
      args: [],
    );
  }

  /// `Your Health, Our Priority`
  String get on3Title {
    return Intl.message(
      'Your Health, Our Priority',
      name: 'on3Title',
      desc: '',
      args: [],
    );
  }

  /// `Style Made Simple`
  String get on4Title {
    return Intl.message(
      'Style Made Simple',
      name: 'on4Title',
      desc: '',
      args: [],
    );
  }

  /// `Travel With Ease`
  String get on5Title {
    return Intl.message(
      'Travel With Ease',
      name: 'on5Title',
      desc: '',
      args: [],
    );
  }

  /// `Simplify Your Home Care`
  String get on6Title {
    return Intl.message(
      'Simplify Your Home Care',
      name: 'on6Title',
      desc: '',
      args: [],
    );
  }

  /// `Explore a wide range of properties tailored to your needs, and buy your future home with confidence and convenience all in one place`
  String get on1Desc {
    return Intl.message(
      'Explore a wide range of properties tailored to your needs, and buy your future home with confidence and convenience all in one place',
      name: 'on1Desc',
      desc: '',
      args: [],
    );
  }

  /// `Discover new and used cars from trusted sellers, compare prices, and make your next purchase effortlessly — all within the app`
  String get on2Desc {
    return Intl.message(
      'Discover new and used cars from trusted sellers, compare prices, and make your next purchase effortlessly — all within the app',
      name: 'on2Desc',
      desc: '',
      args: [],
    );
  }

  /// `Book doctor appointments, access medical services, and manage your health records easily — anytime, anywhere`
  String get on3Desc {
    return Intl.message(
      'Book doctor appointments, access medical services, and manage your health records easily — anytime, anywhere',
      name: 'on3Desc',
      desc: '',
      args: [],
    );
  }

  /// `Find top salons near you, book appointments instantly, and enjoy beauty and grooming services tailored to your style`
  String get on4Desc {
    return Intl.message(
      'Find top salons near you, book appointments instantly, and enjoy beauty and grooming services tailored to your style',
      name: 'on4Desc',
      desc: '',
      args: [],
    );
  }

  /// `Book reliable rides between cities with comfort and safety. Choose your route, time, and seat — and travel worry-free`
  String get on5Desc {
    return Intl.message(
      'Book reliable rides between cities with comfort and safety. Choose your route, time, and seat — and travel worry-free',
      name: 'on5Desc',
      desc: '',
      args: [],
    );
  }

  /// `Find trusted home services that make your daily life easier, and book what you need with ease and confidence`
  String get on6Desc {
    return Intl.message(
      'Find trusted home services that make your daily life easier, and book what you need with ease and confidence',
      name: 'on6Desc',
      desc: '',
      args: [],
    );
  }

  /// `skip`
  String get skip {
    return Intl.message('skip', name: 'skip', desc: '', args: []);
  }

  /// `No image`
  String get no_image {
    return Intl.message('No image', name: 'no_image', desc: '', args: []);
  }

  /// `see all home services`
  String get seeAllHomeServices {
    return Intl.message(
      'see all home services',
      name: 'seeAllHomeServices',
      desc: '',
      args: [],
    );
  }

  /// `no items`
  String get noItems {
    return Intl.message('no items', name: 'noItems', desc: '', args: []);
  }

  /// `Choose the type of trip`
  String get chooseTripType {
    return Intl.message(
      'Choose the type of trip',
      name: 'chooseTripType',
      desc: '',
      args: [],
    );
  }

  /// `Hospitals`
  String get Hospitals {
    return Intl.message('Hospitals', name: 'Hospitals', desc: '', args: []);
  }

  /// `select type of booking`
  String get selectBookType {
    return Intl.message(
      'select type of booking',
      name: 'selectBookType',
      desc: '',
      args: [],
    );
  }

  /// `call booking`
  String get bookOnPhone {
    return Intl.message(
      'call booking',
      name: 'bookOnPhone',
      desc: '',
      args: [],
    );
  }

  /// `No services yet!`
  String get no_services {
    return Intl.message(
      'No services yet!',
      name: 'no_services',
      desc: '',
      args: [],
    );
  }

  /// `add review`
  String get addReview {
    return Intl.message('add review', name: 'addReview', desc: '', args: []);
  }

  /// `your review added successfully`
  String get yourReviewAddedSuccess {
    return Intl.message(
      'your review added successfully',
      name: 'yourReviewAddedSuccess',
      desc: '',
      args: [],
    );
  }

  /// `quantity added successfully`
  String get quantityAddedSuccessfully {
    return Intl.message(
      'quantity added successfully',
      name: 'quantityAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Cities`
  String get cities {
    return Intl.message('Cities', name: 'cities', desc: '', args: []);
  }

  /// `Inspection price`
  String get inspection_price {
    return Intl.message(
      'Inspection price',
      name: 'inspection_price',
      desc: '',
      args: [],
    );
  }

  /// `Price Per meter`
  String get per_meter_price {
    return Intl.message(
      'Price Per meter',
      name: 'per_meter_price',
      desc: '',
      args: [],
    );
  }

  /// `Company Trips`
  String get CompanyTrips {
    return Intl.message(
      'Company Trips',
      name: 'CompanyTrips',
      desc: '',
      args: [],
    );
  }

  /// `Distance Range`
  String get DistanceRange {
    return Intl.message(
      'Distance Range',
      name: 'DistanceRange',
      desc: '',
      args: [],
    );
  }

  /// `No Description yet!`
  String get no_description_yet {
    return Intl.message(
      'No Description yet!',
      name: 'no_description_yet',
      desc: '',
      args: [],
    );
  }

  /// `See All Hospitals`
  String get seeAllHospitals {
    return Intl.message(
      'See All Hospitals',
      name: 'seeAllHospitals',
      desc: '',
      args: [],
    );
  }

  /// `See All Pharmacies`
  String get seeAllPharmacies {
    return Intl.message(
      'See All Pharmacies',
      name: 'seeAllPharmacies',
      desc: '',
      args: [],
    );
  }

  /// `See All Clinics`
  String get seeAllClinics {
    return Intl.message(
      'See All Clinics',
      name: 'seeAllClinics',
      desc: '',
      args: [],
    );
  }

  /// `See All Doctors`
  String get seeAllDoctors {
    return Intl.message(
      'See All Doctors',
      name: 'seeAllDoctors',
      desc: '',
      args: [],
    );
  }

  /// `See All Nurses`
  String get seeAllNurses {
    return Intl.message(
      'See All Nurses',
      name: 'seeAllNurses',
      desc: '',
      args: [],
    );
  }

  /// `Find ways to have fun that you enjoy`
  String get find_ways_to_have_fun_that_you_enjoy {
    return Intl.message(
      'Find ways to have fun that you enjoy',
      name: 'find_ways_to_have_fun_that_you_enjoy',
      desc: '',
      args: [],
    );
  }

  /// `Entertainment`
  String get entertainment {
    return Intl.message(
      'Entertainment',
      name: 'entertainment',
      desc: '',
      args: [],
    );
  }

  /// `Show more`
  String get show_more {
    return Intl.message('Show more', name: 'show_more', desc: '', args: []);
  }

  /// `Show less`
  String get show_less {
    return Intl.message('Show less', name: 'show_less', desc: '', args: []);
  }

  /// `New`
  String get newCar {
    return Intl.message('New', name: 'newCar', desc: '', args: []);
  }

  /// `Used`
  String get usedCar {
    return Intl.message('Used', name: 'usedCar', desc: '', args: []);
  }

  /// `Car Condition`
  String get carCondition {
    return Intl.message(
      'Car Condition',
      name: 'carCondition',
      desc: '',
      args: [],
    );
  }

  /// `travelers number should be smaller than 33`
  String get travNumber {
    return Intl.message(
      'travelers number should be smaller than 33',
      name: 'travNumber',
      desc: '',
      args: [],
    );
  }

  /// `Laboratory Rate`
  String get LaboratoryRate {
    return Intl.message(
      'Laboratory Rate',
      name: 'LaboratoryRate',
      desc: '',
      args: [],
    );
  }

  /// `Radiology Rate`
  String get RadiologyRate {
    return Intl.message(
      'Radiology Rate',
      name: 'RadiologyRate',
      desc: '',
      args: [],
    );
  }

  /// `Accepted Insurance`
  String get AcceptedInsurance {
    return Intl.message(
      'Accepted Insurance',
      name: 'AcceptedInsurance',
      desc: '',
      args: [],
    );
  }

  /// `Popular Tests`
  String get PopularTests {
    return Intl.message(
      'Popular Tests',
      name: 'PopularTests',
      desc: '',
      args: [],
    );
  }

  /// `Amenities`
  String get Amenities {
    return Intl.message('Amenities', name: 'Amenities', desc: '', args: []);
  }

  /// `Laboratory Hours`
  String get LabHours {
    return Intl.message(
      'Laboratory Hours',
      name: 'LabHours',
      desc: '',
      args: [],
    );
  }

  /// `Radiology Hours`
  String get RadHours {
    return Intl.message(
      'Radiology Hours',
      name: 'RadHours',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get Day {
    return Intl.message('Day', name: 'Day', desc: '', args: []);
  }

  /// `Operating Hours`
  String get OperatingHours {
    return Intl.message(
      'Operating Hours',
      name: 'OperatingHours',
      desc: '',
      args: [],
    );
  }

  /// `See All Radiologies`
  String get seeAllRadiologies {
    return Intl.message(
      'See All Radiologies',
      name: 'seeAllRadiologies',
      desc: '',
      args: [],
    );
  }

  /// `Radiologies`
  String get Radiologies {
    return Intl.message('Radiologies', name: 'Radiologies', desc: '', args: []);
  }

  /// `Laboratories`
  String get Laboratories {
    return Intl.message(
      'Laboratories',
      name: 'Laboratories',
      desc: '',
      args: [],
    );
  }

  /// `See All Laboratories`
  String get seeAllLaboratories {
    return Intl.message(
      'See All Laboratories',
      name: 'seeAllLaboratories',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
