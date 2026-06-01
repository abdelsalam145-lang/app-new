import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @welcome_msg.
  ///
  /// In en, this message translates to:
  /// **'welcome to the capital of The universe'**
  String get welcome_msg;

  /// No description provided for @create_account.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get create_account;

  /// No description provided for @enter_your_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enter_your_name;

  /// No description provided for @enter_your_phone.
  ///
  /// In en, this message translates to:
  /// **'5XXXXXXXX'**
  String get enter_your_phone;

  /// No description provided for @select_city.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get select_city;

  /// No description provided for @enter_your_address.
  ///
  /// In en, this message translates to:
  /// **'Enter your detailed address'**
  String get enter_your_address;

  /// No description provided for @login_redirect.
  ///
  /// In en, this message translates to:
  /// **'Already have an account'**
  String get login_redirect;

  /// No description provided for @full_name.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get full_name;

  /// No description provided for @phone_number.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_number;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @mecca.
  ///
  /// In en, this message translates to:
  /// **'Mecca'**
  String get mecca;

  /// No description provided for @jeddah.
  ///
  /// In en, this message translates to:
  /// **'Jeddah'**
  String get jeddah;

  /// No description provided for @clicking_accept_terms.
  ///
  /// In en, this message translates to:
  /// **'By clicking Create Account, you agree to the'**
  String get clicking_accept_terms;

  /// No description provided for @terms_and_conditions.
  ///
  /// In en, this message translates to:
  /// **'terms and conditions'**
  String get terms_and_conditions;

  /// No description provided for @have_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get have_account;

  /// No description provided for @dont_have_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dont_have_account;

  /// No description provided for @log_in.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get log_in;

  /// No description provided for @sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up;

  /// No description provided for @welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcome_back;

  /// No description provided for @enter_the_data.
  ///
  /// In en, this message translates to:
  /// **'Enter the following data to be able to access your account'**
  String get enter_the_data;

  /// No description provided for @send_otp.
  ///
  /// In en, this message translates to:
  /// **'Send Verification Code'**
  String get send_otp;

  /// No description provided for @terms_login.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the'**
  String get terms_login;

  /// No description provided for @terms_of_use.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get terms_of_use;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy_policy;

  /// No description provided for @enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Enter Verification Code'**
  String get enter_otp;

  /// No description provided for @otp_sent_to.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification code to your phone number'**
  String get otp_sent_to;

  /// No description provided for @didnt_receive_code.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive a code?'**
  String get didnt_receive_code;

  /// No description provided for @request_new_code.
  ///
  /// In en, this message translates to:
  /// **'Request a new code'**
  String get request_new_code;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @register_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your data to create a new account'**
  String get register_subtitle;

  /// No description provided for @set_current_location.
  ///
  /// In en, this message translates to:
  /// **'Set my current location'**
  String get set_current_location;

  /// No description provided for @login_now.
  ///
  /// In en, this message translates to:
  /// **'Login now'**
  String get login_now;

  /// No description provided for @onboarding_title_1.
  ///
  /// In en, this message translates to:
  /// **'The First Choice for Elevator Services'**
  String get onboarding_title_1;

  /// No description provided for @onboarding_subtitle_1.
  ///
  /// In en, this message translates to:
  /// **'We provide you with the best and latest international elevator types with various specifications and technologies'**
  String get onboarding_subtitle_1;

  /// No description provided for @onboarding_title_2.
  ///
  /// In en, this message translates to:
  /// **'Experience and Quality You Can Rely On'**
  String get onboarding_title_2;

  /// No description provided for @onboarding_subtitle_2.
  ///
  /// In en, this message translates to:
  /// **'A specialized team with high expertise, guaranteeing the best quality and fast service in the least time and the best way'**
  String get onboarding_subtitle_2;

  /// No description provided for @onboarding_title_3.
  ///
  /// In en, this message translates to:
  /// **'Track Your Request With Ease'**
  String get onboarding_title_3;

  /// No description provided for @onboarding_subtitle_3.
  ///
  /// In en, this message translates to:
  /// **'Through the app, track your orders, know all request details and stay up to date with the latest news'**
  String get onboarding_subtitle_3;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @home_greeting.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get home_greeting;

  /// No description provided for @home_subtitle.
  ///
  /// In en, this message translates to:
  /// **'How can we help you today?'**
  String get home_subtitle;

  /// No description provided for @home_profile_placeholder.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get home_profile_placeholder;

  /// No description provided for @banner_title.
  ///
  /// In en, this message translates to:
  /// **'Request Elevator Service Easily'**
  String get banner_title;

  /// No description provided for @banner_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Submit maintenance or repair requests and track them clearly'**
  String get banner_subtitle;

  /// No description provided for @create_new_request.
  ///
  /// In en, this message translates to:
  /// **'Create New Request'**
  String get create_new_request;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @service_installation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get service_installation;

  /// No description provided for @service_faults.
  ///
  /// In en, this message translates to:
  /// **'Faults'**
  String get service_faults;

  /// No description provided for @service_maintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get service_maintenance;

  /// No description provided for @service_spare_parts.
  ///
  /// In en, this message translates to:
  /// **'Spare Parts'**
  String get service_spare_parts;

  /// No description provided for @service_inspection.
  ///
  /// In en, this message translates to:
  /// **'Inspection'**
  String get service_inspection;

  /// No description provided for @my_requests.
  ///
  /// In en, this message translates to:
  /// **'Your Requests'**
  String get my_requests;

  /// No description provided for @view_requests.
  ///
  /// In en, this message translates to:
  /// **'View Requests'**
  String get view_requests;

  /// No description provided for @view_all.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get view_all;

  /// No description provided for @under_review.
  ///
  /// In en, this message translates to:
  /// **'Under Review'**
  String get under_review;

  /// No description provided for @follow_request.
  ///
  /// In en, this message translates to:
  /// **'Follow Request'**
  String get follow_request;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile;

  /// No description provided for @nav_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get nav_notifications;

  /// No description provided for @nav_tasks.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get nav_tasks;

  /// No description provided for @all_filter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all_filter;

  /// No description provided for @no_orders_found.
  ///
  /// In en, this message translates to:
  /// **'No orders found'**
  String get no_orders_found;

  /// No description provided for @nav_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get nav_settings;

  /// No description provided for @order_number.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order_number;

  /// No description provided for @in_progress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get in_progress;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @assigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get assigned;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get arrived;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get complete;

  /// No description provided for @not_complete.
  ///
  /// In en, this message translates to:
  /// **'Not Completed'**
  String get not_complete;

  /// No description provided for @need_spare_parts.
  ///
  /// In en, this message translates to:
  /// **'Needs Spare Parts'**
  String get need_spare_parts;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @settings_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language;

  /// No description provided for @settings_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get settings_logout;

  /// No description provided for @settings_logout_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get settings_logout_confirm;

  /// No description provided for @settings_arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get settings_arabic;

  /// No description provided for @settings_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settings_english;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @phone_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Saudi mobile number'**
  String get phone_validation_error;

  /// No description provided for @validation_phone_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get validation_phone_invalid;

  /// No description provided for @change_phone.
  ///
  /// In en, this message translates to:
  /// **'Change Number'**
  String get change_phone;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get edit_profile;

  /// No description provided for @save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get save_changes;

  /// No description provided for @profile_updated_success.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profile_updated_success;

  /// No description provided for @validation_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validation_required;

  /// No description provided for @validation_digits_only.
  ///
  /// In en, this message translates to:
  /// **'Please enter numbers only'**
  String get validation_digits_only;

  /// No description provided for @validation_name_too_short.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get validation_name_too_short;

  /// No description provided for @validation_name_too_long.
  ///
  /// In en, this message translates to:
  /// **'Name must not exceed 50 characters'**
  String get validation_name_too_long;

  /// No description provided for @validation_name_invalid.
  ///
  /// In en, this message translates to:
  /// **'Name must contain letters only'**
  String get validation_name_invalid;

  /// No description provided for @validation_name_two_words.
  ///
  /// In en, this message translates to:
  /// **'Please enter both first and last name'**
  String get validation_name_two_words;

  /// No description provided for @validation_city_required.
  ///
  /// In en, this message translates to:
  /// **'Please select a city'**
  String get validation_city_required;

  /// No description provided for @validation_address_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get validation_address_required;

  /// No description provided for @validation_location_required.
  ///
  /// In en, this message translates to:
  /// **'Please pick your location on the map'**
  String get validation_location_required;

  /// No description provided for @validation_elevator_name_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter the building name'**
  String get validation_elevator_name_required;

  /// No description provided for @error_title.
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get error_title;

  /// No description provided for @error_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data. Please check your connection and try again.'**
  String get error_subtitle;

  /// No description provided for @error_retry.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get error_retry;

  /// No description provided for @service_request_title.
  ///
  /// In en, this message translates to:
  /// **'Service Request'**
  String get service_request_title;

  /// No description provided for @contact_info.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contact_info;

  /// No description provided for @contact_info_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter your basic contact info'**
  String get contact_info_subtitle;

  /// No description provided for @elevator_section.
  ///
  /// In en, this message translates to:
  /// **'Service Location'**
  String get elevator_section;

  /// No description provided for @elevator_section_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Specify the service location precisely'**
  String get elevator_section_subtitle;

  /// No description provided for @saved_elevators.
  ///
  /// In en, this message translates to:
  /// **'Saved Addresses'**
  String get saved_elevators;

  /// No description provided for @no_saved_elevators.
  ///
  /// In en, this message translates to:
  /// **'No registered buildings for this city'**
  String get no_saved_elevators;

  /// No description provided for @add_new_elevator.
  ///
  /// In en, this message translates to:
  /// **'Add New Building'**
  String get add_new_elevator;

  /// No description provided for @select_elevator_error.
  ///
  /// In en, this message translates to:
  /// **'Please select an Address or add a new one to proceed'**
  String get select_elevator_error;

  /// No description provided for @request_details.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get request_details;

  /// No description provided for @request_details_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Info that helps us serve you better'**
  String get request_details_subtitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Request Description'**
  String get description;

  /// No description provided for @enter_description.
  ///
  /// In en, this message translates to:
  /// **'Write a brief description of the required service...'**
  String get enter_description;

  /// No description provided for @additional_notes.
  ///
  /// In en, this message translates to:
  /// **'Additional Notes'**
  String get additional_notes;

  /// No description provided for @technician_report.
  ///
  /// In en, this message translates to:
  /// **'Technician Report'**
  String get technician_report;

  /// No description provided for @enter_notes.
  ///
  /// In en, this message translates to:
  /// **'Add any additional notes (optional)'**
  String get enter_notes;

  /// No description provided for @submit_request.
  ///
  /// In en, this message translates to:
  /// **'Submit Request'**
  String get submit_request;

  /// No description provided for @service_request_submitted.
  ///
  /// In en, this message translates to:
  /// **'Your request has been submitted successfully'**
  String get service_request_submitted;

  /// No description provided for @elevator_number.
  ///
  /// In en, this message translates to:
  /// **'Elevator Number'**
  String get elevator_number;

  /// No description provided for @enter_elevator_number.
  ///
  /// In en, this message translates to:
  /// **'Enter elevator number'**
  String get enter_elevator_number;

  /// No description provided for @elevator_name.
  ///
  /// In en, this message translates to:
  /// **'Building Name'**
  String get elevator_name;

  /// No description provided for @enter_elevator_name.
  ///
  /// In en, this message translates to:
  /// **'Enter Building Name'**
  String get enter_elevator_name;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @enter_district.
  ///
  /// In en, this message translates to:
  /// **'Enter district'**
  String get enter_district;

  /// No description provided for @elevator_type.
  ///
  /// In en, this message translates to:
  /// **'Elevator Type'**
  String get elevator_type;

  /// No description provided for @select_elevator_type.
  ///
  /// In en, this message translates to:
  /// **'Select elevator type'**
  String get select_elevator_type;

  /// No description provided for @enter_elevator_type.
  ///
  /// In en, this message translates to:
  /// **'Enter elevator type'**
  String get enter_elevator_type;

  /// No description provided for @official_number.
  ///
  /// In en, this message translates to:
  /// **'Official Number'**
  String get official_number;

  /// No description provided for @official_number_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. CR-554433'**
  String get official_number_hint;

  /// No description provided for @address_text.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address_text;

  /// No description provided for @enter_address_text.
  ///
  /// In en, this message translates to:
  /// **'Enter detailed address'**
  String get enter_address_text;

  /// No description provided for @location_label.
  ///
  /// In en, this message translates to:
  /// **'Pick Location on Map'**
  String get location_label;

  /// No description provided for @save_elevator.
  ///
  /// In en, this message translates to:
  /// **'Save Address'**
  String get save_elevator;

  /// No description provided for @edit_elevator.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get edit_elevator;

  /// No description provided for @elevator_saved_success.
  ///
  /// In en, this message translates to:
  /// **'Building saved successfully'**
  String get elevator_saved_success;

  /// No description provided for @elevator_updated_success.
  ///
  /// In en, this message translates to:
  /// **'Building updated successfully'**
  String get elevator_updated_success;

  /// No description provided for @elevator_deleted_success.
  ///
  /// In en, this message translates to:
  /// **'Building deleted successfully'**
  String get elevator_deleted_success;

  /// No description provided for @delete_elevator_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this building?'**
  String get delete_elevator_confirmation;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @tap_to_select.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tap_to_select;

  /// No description provided for @elevator_panoramic.
  ///
  /// In en, this message translates to:
  /// **'Panoramic'**
  String get elevator_panoramic;

  /// No description provided for @elevator_hydraulic.
  ///
  /// In en, this message translates to:
  /// **'Hydraulic'**
  String get elevator_hydraulic;

  /// No description provided for @elevator_traction.
  ///
  /// In en, this message translates to:
  /// **'Traction (Electric)'**
  String get elevator_traction;

  /// No description provided for @elevator_mrl.
  ///
  /// In en, this message translates to:
  /// **'Machine Room-Less'**
  String get elevator_mrl;

  /// No description provided for @elevator_freight.
  ///
  /// In en, this message translates to:
  /// **'Freight'**
  String get elevator_freight;

  /// No description provided for @subscribed.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get subscribed;

  /// No description provided for @responsible_person.
  ///
  /// In en, this message translates to:
  /// **'Responsible Person'**
  String get responsible_person;

  /// No description provided for @responsible_person_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Hotel Manager, Building Supervisor'**
  String get responsible_person_hint;

  /// No description provided for @responsible_phone.
  ///
  /// In en, this message translates to:
  /// **'Responsible Person\'s Phone'**
  String get responsible_phone;

  /// No description provided for @responsible_phone_hint.
  ///
  /// In en, this message translates to:
  /// **' 5XX XXX XXXX'**
  String get responsible_phone_hint;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @maintenance_covered.
  ///
  /// In en, this message translates to:
  /// **'Has Maintenance Contract'**
  String get maintenance_covered;

  /// No description provided for @has_active_elevator.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get has_active_elevator;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @delete_account_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action cannot be undone.'**
  String get delete_account_confirmation;

  /// No description provided for @delete_account_success.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted successfully'**
  String get delete_account_success;

  /// No description provided for @delete_account_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account. Please try again later.'**
  String get delete_account_error;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @change_phone_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new phone number. A verification code will be sent to it.'**
  String get change_phone_subtitle;

  /// No description provided for @phone_changed_success.
  ///
  /// In en, this message translates to:
  /// **'Phone number changed successfully'**
  String get phone_changed_success;

  /// No description provided for @code_sent_to_phone.
  ///
  /// In en, this message translates to:
  /// **'A verification code was sent to {phone}'**
  String code_sent_to_phone(String phone);

  /// No description provided for @orders_title.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get orders_title;

  /// No description provided for @orders_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Track all your maintenance requests'**
  String get orders_subtitle;

  /// No description provided for @filter_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get filter_new;

  /// No description provided for @filter_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get filter_active;

  /// No description provided for @filter_finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get filter_finished;

  /// No description provided for @floor_label.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor_label;

  /// No description provided for @time_just_now.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get time_just_now;

  /// No description provided for @time_minutes_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String time_minutes_ago(int count);

  /// No description provided for @time_hours_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} hr ago'**
  String time_hours_ago(int count);

  /// No description provided for @time_days_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String time_days_ago(int count);

  /// No description provided for @order_details_title.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get order_details_title;

  /// No description provided for @order_details_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get order_details_date;

  /// No description provided for @order_details_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get order_details_time;

  /// No description provided for @order_details_technician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get order_details_technician;

  /// No description provided for @order_details_technician_info.
  ///
  /// In en, this message translates to:
  /// **'Technician Information'**
  String get order_details_technician_info;

  /// No description provided for @order_details_manager_info.
  ///
  /// In en, this message translates to:
  /// **'Manager Information'**
  String get order_details_manager_info;

  /// No description provided for @order_details_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get order_details_type;

  /// No description provided for @order_details_elevators_count.
  ///
  /// In en, this message translates to:
  /// **'Number of Elevators'**
  String get order_details_elevators_count;

  /// No description provided for @order_details_floors_count.
  ///
  /// In en, this message translates to:
  /// **'Number of Floors'**
  String get order_details_floors_count;

  /// No description provided for @order_details_notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get order_details_notes;

  /// No description provided for @order_details_empty_notes.
  ///
  /// In en, this message translates to:
  /// **'No notes were added.'**
  String get order_details_empty_notes;

  /// No description provided for @order_details_execution_photos.
  ///
  /// In en, this message translates to:
  /// **'Execution Photos'**
  String get order_details_execution_photos;

  /// No description provided for @order_details_before.
  ///
  /// In en, this message translates to:
  /// **'Before:'**
  String get order_details_before;

  /// No description provided for @order_details_after.
  ///
  /// In en, this message translates to:
  /// **'After:'**
  String get order_details_after;

  /// No description provided for @order_details_no_image.
  ///
  /// In en, this message translates to:
  /// **'No image available'**
  String get order_details_no_image;

  /// No description provided for @order_details_load_error_title.
  ///
  /// In en, this message translates to:
  /// **'Unable to load order'**
  String get order_details_load_error_title;

  /// No description provided for @order_details_fallback_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to load order details'**
  String get order_details_fallback_error;

  /// No description provided for @order_details_step_requested.
  ///
  /// In en, this message translates to:
  /// **'Request Sent'**
  String get order_details_step_requested;

  /// No description provided for @order_details_step_assigned.
  ///
  /// In en, this message translates to:
  /// **'Technician Assigned'**
  String get order_details_step_assigned;

  /// No description provided for @status_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get status_new;

  /// No description provided for @technician_update_status_title.
  ///
  /// In en, this message translates to:
  /// **'Update Order Status'**
  String get technician_update_status_title;

  /// No description provided for @technician_image_before.
  ///
  /// In en, this message translates to:
  /// **'Before Execution Image'**
  String get technician_image_before;

  /// No description provided for @technician_image_after.
  ///
  /// In en, this message translates to:
  /// **'After Execution Image'**
  String get technician_image_after;

  /// No description provided for @technician_report_label.
  ///
  /// In en, this message translates to:
  /// **'Report (optional)'**
  String get technician_report_label;

  /// No description provided for @technician_pick_image.
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get technician_pick_image;

  /// No description provided for @technician_change_image.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get technician_change_image;

  /// No description provided for @technician_orders_title.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get technician_orders_title;

  /// No description provided for @technician_no_orders.
  ///
  /// In en, this message translates to:
  /// **'No orders'**
  String get technician_no_orders;

  /// No description provided for @technician_latest_orders.
  ///
  /// In en, this message translates to:
  /// **'Latest Orders'**
  String get technician_latest_orders;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @manager_no_orders.
  ///
  /// In en, this message translates to:
  /// **'No orders'**
  String get manager_no_orders;

  /// No description provided for @manager_assigned_technician.
  ///
  /// In en, this message translates to:
  /// **'Technician: {name}'**
  String manager_assigned_technician(String name);

  /// No description provided for @manager_no_technicians_available.
  ///
  /// In en, this message translates to:
  /// **'No technicians available'**
  String get manager_no_technicians_available;

  /// No description provided for @manager_technician_id_label.
  ///
  /// In en, this message translates to:
  /// **'Technician ID'**
  String get manager_technician_id_label;

  /// No description provided for @manager_latest_orders.
  ///
  /// In en, this message translates to:
  /// **'Latest Orders'**
  String get manager_latest_orders;

  /// No description provided for @manager_accept_order.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get manager_accept_order;

  /// No description provided for @manager_reject_order.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get manager_reject_order;

  /// No description provided for @manager_order_number.
  ///
  /// In en, this message translates to:
  /// **'#{id}'**
  String manager_order_number(String id);

  /// No description provided for @search_location_hint.
  ///
  /// In en, this message translates to:
  /// **'Search for a location...'**
  String get search_location_hint;

  /// No description provided for @selected_location_label.
  ///
  /// In en, this message translates to:
  /// **'Selected location'**
  String get selected_location_label;

  /// No description provided for @change_location.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change_location;

  /// No description provided for @manager_orders_title.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get manager_orders_title;

  /// No description provided for @manager_customer_id.
  ///
  /// In en, this message translates to:
  /// **'Customer ID'**
  String get manager_customer_id;

  /// No description provided for @manager_manager_id.
  ///
  /// In en, this message translates to:
  /// **'Manager ID'**
  String get manager_manager_id;

  /// No description provided for @manager_category_id.
  ///
  /// In en, this message translates to:
  /// **'Category ID'**
  String get manager_category_id;

  /// No description provided for @manager_elevator_id.
  ///
  /// In en, this message translates to:
  /// **'Elevator ID'**
  String get manager_elevator_id;

  /// No description provided for @manager_rejection_reason.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason'**
  String get manager_rejection_reason;

  /// No description provided for @manager_not_completed_reason.
  ///
  /// In en, this message translates to:
  /// **'Not Completed Reason'**
  String get manager_not_completed_reason;

  /// No description provided for @order_details_spare_parts_title.
  ///
  /// In en, this message translates to:
  /// **'Required Spare Parts'**
  String get order_details_spare_parts_title;

  /// No description provided for @manager_created_at.
  ///
  /// In en, this message translates to:
  /// **'Created At'**
  String get manager_created_at;

  /// No description provided for @manager_updated_at.
  ///
  /// In en, this message translates to:
  /// **'Updated At'**
  String get manager_updated_at;

  /// No description provided for @manager_assign_technician.
  ///
  /// In en, this message translates to:
  /// **'Assign Technician'**
  String get manager_assign_technician;

  /// No description provided for @manager_change_technician.
  ///
  /// In en, this message translates to:
  /// **'Change Technician'**
  String get manager_change_technician;

  /// No description provided for @technician_on_the_way.
  ///
  /// In en, this message translates to:
  /// **'On the Way'**
  String get technician_on_the_way;

  /// No description provided for @technician_on_progress.
  ///
  /// In en, this message translates to:
  /// **'On Progress'**
  String get technician_on_progress;

  /// No description provided for @technician_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get technician_available;

  /// No description provided for @client_info.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get client_info;

  /// No description provided for @user_review.
  ///
  /// In en, this message translates to:
  /// **'User Review'**
  String get user_review;

  /// No description provided for @client_primary_phone.
  ///
  /// In en, this message translates to:
  /// **'Primary Phone'**
  String get client_primary_phone;

  /// No description provided for @client_secondary_phone.
  ///
  /// In en, this message translates to:
  /// **'Secondary Phone'**
  String get client_secondary_phone;

  /// No description provided for @copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied_to_clipboard;

  /// No description provided for @tap_to_view_client.
  ///
  /// In en, this message translates to:
  /// **'Tap to view client info'**
  String get tap_to_view_client;

  /// No description provided for @map_coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get map_coordinates;

  /// No description provided for @open_in_google_maps.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get open_in_google_maps;

  /// No description provided for @error_generic_message.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get error_generic_message;

  /// No description provided for @error_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'The connection took too long. Please try again in a moment.'**
  String get error_connection_timeout;

  /// No description provided for @error_server_unreachable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the server. Please check your internet connection and try again.'**
  String get error_server_unreachable;

  /// No description provided for @error_empty_response.
  ///
  /// In en, this message translates to:
  /// **'We didn\'t receive the expected data. Please try again.'**
  String get error_empty_response;

  /// No description provided for @error_invalid_response.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t process the server response. Please try again.'**
  String get error_invalid_response;

  /// No description provided for @error_home_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the home data right now. Please try again.'**
  String get error_home_load_message;

  /// No description provided for @error_profile_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your profile right now. Please try again.'**
  String get error_profile_load_message;

  /// No description provided for @error_profile_update_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t save your profile changes right now. Please try again.'**
  String get error_profile_update_message;

  /// No description provided for @error_profile_delete_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t delete your account right now. Please try again later.'**
  String get error_profile_delete_message;

  /// No description provided for @error_phone_code_send_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send the verification code right now. Please try again.'**
  String get error_phone_code_send_message;

  /// No description provided for @error_phone_code_confirm_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify the code right now. Please try again.'**
  String get error_phone_code_confirm_message;

  /// No description provided for @error_auth_register_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t create your account right now. Please try again.'**
  String get error_auth_register_message;

  /// No description provided for @error_auth_login_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send the login code right now. Please try again.'**
  String get error_auth_login_message;

  /// No description provided for @error_auth_verify_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify the code right now. Please try again.'**
  String get error_auth_verify_message;

  /// No description provided for @error_auth_resend_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t resend the code right now. Please try again.'**
  String get error_auth_resend_message;

  /// No description provided for @error_elevators_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your saved addresses right now. Please try again.'**
  String get error_elevators_load_message;

  /// No description provided for @error_elevator_create_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t save the address right now. Please try again.'**
  String get error_elevator_create_message;

  /// No description provided for @error_elevator_update_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t update the address right now. Please try again.'**
  String get error_elevator_update_message;

  /// No description provided for @error_service_request_submit_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t submit your request right now. Please try again.'**
  String get error_service_request_submit_message;

  /// No description provided for @error_order_details_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the order details right now. Please try again.'**
  String get error_order_details_load_message;

  /// No description provided for @error_technician_orders_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the technician orders right now. Please try again.'**
  String get error_technician_orders_load_message;

  /// No description provided for @error_technician_status_update_message.
  ///
  /// In en, this message translates to:
  /// **'Failed to update the order status. Please try again.'**
  String get error_technician_status_update_message;

  /// No description provided for @error_manager_orders_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the orders right now. Please try again.'**
  String get error_manager_orders_load_message;

  /// No description provided for @error_manager_technicians_load_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the technicians right now. Please try again.'**
  String get error_manager_technicians_load_message;

  /// No description provided for @error_manager_assign_technician_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t assign the technician right now. Please try again.'**
  String get error_manager_assign_technician_message;

  /// No description provided for @error_manager_accept_order_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t accept the order right now. Please try again.'**
  String get error_manager_accept_order_message;

  /// No description provided for @error_manager_reject_order_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reject the order right now. Please try again.'**
  String get error_manager_reject_order_message;

  /// No description provided for @error_location_resolve_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t resolve that location. Please try another one.'**
  String get error_location_resolve_message;

  /// No description provided for @error_location_current_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t get your current location. Please try again.'**
  String get error_location_current_message;

  /// No description provided for @error_pick_location_on_map.
  ///
  /// In en, this message translates to:
  /// **'Please pick the location on the map to continue.'**
  String get error_pick_location_on_map;

  /// No description provided for @technician_accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get technician_accept;

  /// No description provided for @technician_reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get technician_reject;

  /// No description provided for @technician_start_work_title.
  ///
  /// In en, this message translates to:
  /// **'Start Work'**
  String get technician_start_work_title;

  /// No description provided for @technician_start_work_btn.
  ///
  /// In en, this message translates to:
  /// **'Start Work'**
  String get technician_start_work_btn;

  /// No description provided for @technician_end_work_title.
  ///
  /// In en, this message translates to:
  /// **'End Work'**
  String get technician_end_work_title;

  /// No description provided for @technician_end_work_btn.
  ///
  /// In en, this message translates to:
  /// **'End Work'**
  String get technician_end_work_btn;

  /// No description provided for @technician_before_photos_title.
  ///
  /// In en, this message translates to:
  /// **'Pre-Repair Photos'**
  String get technician_before_photos_title;

  /// No description provided for @technician_before_photos_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please attach a photo showing the elevator or faulty part before starting work'**
  String get technician_before_photos_subtitle;

  /// No description provided for @technician_after_photos_title.
  ///
  /// In en, this message translates to:
  /// **'Post-Repair Photos'**
  String get technician_after_photos_title;

  /// No description provided for @technician_after_photos_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please attach a photo showing the elevator or faulty part after completing work'**
  String get technician_after_photos_subtitle;

  /// No description provided for @technician_pick_media.
  ///
  /// In en, this message translates to:
  /// **'Capture or pick a photo or video'**
  String get technician_pick_media;

  /// No description provided for @technician_technical_report.
  ///
  /// In en, this message translates to:
  /// **'Technical Report'**
  String get technician_technical_report;

  /// No description provided for @technician_technical_report_hint.
  ///
  /// In en, this message translates to:
  /// **'Write a detailed description of what was done to resolve the issue'**
  String get technician_technical_report_hint;

  /// No description provided for @technician_order_status_label.
  ///
  /// In en, this message translates to:
  /// **'Order Status'**
  String get technician_order_status_label;

  /// No description provided for @technician_status_complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get technician_status_complete;

  /// No description provided for @technician_status_not_complete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get technician_status_not_complete;

  /// No description provided for @technician_status_need_spare_parts.
  ///
  /// In en, this message translates to:
  /// **'Needs Spare Parts'**
  String get technician_status_need_spare_parts;

  /// No description provided for @technician_incomplete_reason_title.
  ///
  /// In en, this message translates to:
  /// **'Reason for Incomplete Work'**
  String get technician_incomplete_reason_title;

  /// No description provided for @technician_spare_parts_title.
  ///
  /// In en, this message translates to:
  /// **'Required Spare Parts'**
  String get technician_spare_parts_title;

  /// No description provided for @technician_spare_parts_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter the spare parts needed to finish the work'**
  String get technician_spare_parts_hint;

  /// No description provided for @technician_reason_client_absent.
  ///
  /// In en, this message translates to:
  /// **'Client Not Available'**
  String get technician_reason_client_absent;

  /// No description provided for @technician_reason_needs_parts.
  ///
  /// In en, this message translates to:
  /// **'Needs Spare Parts'**
  String get technician_reason_needs_parts;

  /// No description provided for @technician_reason_cannot_fix.
  ///
  /// In en, this message translates to:
  /// **'Cannot Repair'**
  String get technician_reason_cannot_fix;

  /// No description provided for @technician_reason_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get technician_reason_other;

  /// No description provided for @technician_reason_other_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter reason for incomplete work'**
  String get technician_reason_other_hint;

  /// No description provided for @technician_reject_reason_title.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason'**
  String get technician_reject_reason_title;

  /// No description provided for @technician_reject_reason_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter rejection reason'**
  String get technician_reject_reason_hint;

  /// No description provided for @technician_photo_required.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one photo before submitting'**
  String get technician_photo_required;

  /// No description provided for @technician_camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get technician_camera;

  /// No description provided for @technician_camera_photo.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get technician_camera_photo;

  /// No description provided for @technician_camera_video.
  ///
  /// In en, this message translates to:
  /// **'Record a video'**
  String get technician_camera_video;

  /// No description provided for @technician_gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get technician_gallery;

  /// No description provided for @technician_status_updated.
  ///
  /// In en, this message translates to:
  /// **'Order status updated successfully'**
  String get technician_status_updated;

  /// No description provided for @notification_mark_all_read.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notification_mark_all_read;

  /// No description provided for @notification_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notification_empty_title;

  /// No description provided for @notification_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ll see notifications here when they arrive'**
  String get notification_empty_subtitle;

  /// No description provided for @notification_new_count.
  ///
  /// In en, this message translates to:
  /// **'{count} new notifications'**
  String notification_new_count(int count);

  /// No description provided for @notification_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notification_today;

  /// No description provided for @notification_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notification_yesterday;

  /// No description provided for @notification_new_badge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get notification_new_badge;

  /// No description provided for @notification_footer_30_days.
  ///
  /// In en, this message translates to:
  /// **'Showing notifications from the last 30 days'**
  String get notification_footer_30_days;

  /// No description provided for @cancel_order.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancel_order;

  /// No description provided for @cancel_order_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this order?'**
  String get cancel_order_confirm;

  /// No description provided for @cancel_reason_hint.
  ///
  /// In en, this message translates to:
  /// **'Reason for cancellation (optional)'**
  String get cancel_reason_hint;

  /// No description provided for @order_details_cancellation_reason.
  ///
  /// In en, this message translates to:
  /// **'Cancellation Reason'**
  String get order_details_cancellation_reason;

  /// No description provided for @error_order_cancel_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t cancel the order right now. Please try again.'**
  String get error_order_cancel_message;

  /// No description provided for @order_review_title.
  ///
  /// In en, this message translates to:
  /// **'Rate This Service'**
  String get order_review_title;

  /// No description provided for @order_review_description.
  ///
  /// In en, this message translates to:
  /// **'Share your feedback about the completed service request.'**
  String get order_review_description;

  /// No description provided for @order_review_question.
  ///
  /// In en, this message translates to:
  /// **'How was your elevator maintenance experience?'**
  String get order_review_question;

  /// No description provided for @order_review_comment_label.
  ///
  /// In en, this message translates to:
  /// **'Add your notes (optional)'**
  String get order_review_comment_label;

  /// No description provided for @order_review_comment_hint.
  ///
  /// In en, this message translates to:
  /// **'Add a comment (optional)'**
  String get order_review_comment_hint;

  /// No description provided for @order_review_pending_title.
  ///
  /// In en, this message translates to:
  /// **'Help us improve this service'**
  String get order_review_pending_title;

  /// No description provided for @order_review_open_cta.
  ///
  /// In en, this message translates to:
  /// **'Rate Service'**
  String get order_review_open_cta;

  /// No description provided for @order_review_summary_title.
  ///
  /// In en, this message translates to:
  /// **'Your Review'**
  String get order_review_summary_title;

  /// No description provided for @order_review_no_comment.
  ///
  /// In en, this message translates to:
  /// **'No comment was added.'**
  String get order_review_no_comment;

  /// No description provided for @order_review_later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get order_review_later;

  /// No description provided for @order_review_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get order_review_submit;

  /// No description provided for @order_review_success.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review'**
  String get order_review_success;

  /// No description provided for @order_review_submitted.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been saved for this order.'**
  String get order_review_submitted;

  /// No description provided for @order_review_submitted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Review submitted successfully'**
  String get order_review_submitted_successfully;

  /// No description provided for @order_review_rating_required.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating before submitting.'**
  String get order_review_rating_required;

  /// No description provided for @error_order_review_submit_message.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t submit your review right now. Please try again.'**
  String get error_order_review_submit_message;

  /// No description provided for @error_settings_content_load_message.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load content. Please try again.'**
  String get error_settings_content_load_message;

  /// No description provided for @error_notification_toggle_message.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update notification setting. Please try again.'**
  String get error_notification_toggle_message;

  /// No description provided for @settings_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_about_us.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get settings_about_us;

  /// No description provided for @settings_support.
  ///
  /// In en, this message translates to:
  /// **'Technical Support'**
  String get settings_support;

  /// No description provided for @settings_privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settings_privacy_policy;

  /// No description provided for @elevator_payment_plan.
  ///
  /// In en, this message translates to:
  /// **'Payment Plan'**
  String get elevator_payment_plan;

  /// No description provided for @elevator_subscription_start.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get elevator_subscription_start;

  /// No description provided for @elevator_subscription_end.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get elevator_subscription_end;

  /// No description provided for @next_visit.
  ///
  /// In en, this message translates to:
  /// **'Next Visit'**
  String get next_visit;

  /// No description provided for @support_contact_numbers.
  ///
  /// In en, this message translates to:
  /// **'Contact Numbers'**
  String get support_contact_numbers;

  /// No description provided for @support_call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get support_call;

  /// No description provided for @support_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get support_copy;

  /// No description provided for @support_copied.
  ///
  /// In en, this message translates to:
  /// **'Number copied'**
  String get support_copied;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
