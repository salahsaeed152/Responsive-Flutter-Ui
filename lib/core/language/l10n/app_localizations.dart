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
/// import 'l10n/app_localizations.dart';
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

  /// No description provided for @helloWorld.
  ///
  /// In en, this message translates to:
  /// **'Hello World'**
  String get helloWorld;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// No description provided for @selectLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get selectLanguageTitle;

  /// No description provided for @your_email.
  ///
  /// In en, this message translates to:
  /// **'Your Email'**
  String get your_email;

  /// No description provided for @complete_your_profile.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Profile'**
  String get complete_your_profile;

  /// No description provided for @fill_profile_to_earn_rewards.
  ///
  /// In en, this message translates to:
  /// **'Fill your profile to start earning rewards!'**
  String get fill_profile_to_earn_rewards;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @spouse_birthday.
  ///
  /// In en, this message translates to:
  /// **'Spouse Birthday'**
  String get spouse_birthday;

  /// No description provided for @first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get first_name;

  /// No description provided for @last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get last_name;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// No description provided for @update_profile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get update_profile;

  /// No description provided for @skip_this_step.
  ///
  /// In en, this message translates to:
  /// **'Skip This Step'**
  String get skip_this_step;

  /// No description provided for @marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital status'**
  String get marital_status;

  /// No description provided for @field_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get field_required;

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

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @visits.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get visits;

  /// No description provided for @my_rewards.
  ///
  /// In en, this message translates to:
  /// **'My Rewards'**
  String get my_rewards;

  /// No description provided for @view_all.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get view_all;

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added:'**
  String get added;

  /// No description provided for @pts.
  ///
  /// In en, this message translates to:
  /// **'points'**
  String get pts;

  /// No description provided for @expiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get expiry;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @claim_reward.
  ///
  /// In en, this message translates to:
  /// **'Claim Reward!'**
  String get claim_reward;

  /// No description provided for @provide_mobile_for_otp.
  ///
  /// In en, this message translates to:
  /// **'Please provide your mobile number to receive a one-time password (OTP) for verification.'**
  String get provide_mobile_for_otp;

  /// No description provided for @otp_verification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otp_verification;

  /// No description provided for @send_otp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get send_otp;

  /// No description provided for @otp_sent_message.
  ///
  /// In en, this message translates to:
  /// **'A one-time password (OTP) has been sent to your phone.'**
  String get otp_sent_message;

  /// No description provided for @enter_code_for_verification.
  ///
  /// In en, this message translates to:
  /// **'Please enter the code below to complete the verification process.'**
  String get enter_code_for_verification;

  /// No description provided for @lets_get_started.
  ///
  /// In en, this message translates to:
  /// **'Let’s Get Started'**
  String get lets_get_started;

  /// No description provided for @i_accept_the.
  ///
  /// In en, this message translates to:
  /// **'I Accept the '**
  String get i_accept_the;

  /// No description provided for @terms_and_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get terms_and_conditions;

  /// No description provided for @start_earning_points.
  ///
  /// In en, this message translates to:
  /// **'Start earning points and unlocking rewards with every purchase.'**
  String get start_earning_points;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @didNot_receive_anything.
  ///
  /// In en, this message translates to:
  /// **'Didn’t Receive Anything?'**
  String get didNot_receive_anything;

  /// No description provided for @resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resend_code;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @shop_now.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shop_now;

  /// No description provided for @shop_online.
  ///
  /// In en, this message translates to:
  /// **'Shop Online'**
  String get shop_online;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @branch_name.
  ///
  /// In en, this message translates to:
  /// **'Branch Name'**
  String get branch_name;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @current_progress.
  ///
  /// In en, this message translates to:
  /// **'Current Progress'**
  String get current_progress;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @keep_going_for_rewards.
  ///
  /// In en, this message translates to:
  /// **'Keep going to win amazing rewards!'**
  String get keep_going_for_rewards;

  /// No description provided for @almost_there.
  ///
  /// In en, this message translates to:
  /// **'Almost there!'**
  String get almost_there;

  /// No description provided for @brand_name.
  ///
  /// In en, this message translates to:
  /// **'Brand Name'**
  String get brand_name;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @points_schema.
  ///
  /// In en, this message translates to:
  /// **'Points Schema'**
  String get points_schema;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @qr_scan.
  ///
  /// In en, this message translates to:
  /// **'QR Scan'**
  String get qr_scan;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @notification_center.
  ///
  /// In en, this message translates to:
  /// **'Notification Center'**
  String get notification_center;

  /// No description provided for @points_expiry.
  ///
  /// In en, this message translates to:
  /// **'Points Expiry'**
  String get points_expiry;

  /// No description provided for @add_points.
  ///
  /// In en, this message translates to:
  /// **'Add Points'**
  String get add_points;

  /// No description provided for @tier_promotion.
  ///
  /// In en, this message translates to:
  /// **'Tier Promotion'**
  String get tier_promotion;

  /// No description provided for @learn_more.
  ///
  /// In en, this message translates to:
  /// **'Learn More'**
  String get learn_more;

  /// No description provided for @offers_and_news.
  ///
  /// In en, this message translates to:
  /// **'Offers & News'**
  String get offers_and_news;

  /// No description provided for @read_more.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get read_more;

  /// No description provided for @send_feedback.
  ///
  /// In en, this message translates to:
  /// **'Send Us Feedback'**
  String get send_feedback;

  /// No description provided for @feedback_message.
  ///
  /// In en, this message translates to:
  /// **'We value your feedback! Please fill out the form below.'**
  String get feedback_message;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @submit_feedback.
  ///
  /// In en, this message translates to:
  /// **'Submit Feedback'**
  String get submit_feedback;

  /// No description provided for @enter_feedback.
  ///
  /// In en, this message translates to:
  /// **'Please enter your feedback.'**
  String get enter_feedback;

  /// No description provided for @thank_you.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get thank_you;

  /// No description provided for @feedback_submitted_success.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been submitted successfully.'**
  String get feedback_submitted_success;

  /// No description provided for @app_language.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get app_language;

  /// No description provided for @profile_settings.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get profile_settings;

  /// No description provided for @edit_profile_info.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile & Information'**
  String get edit_profile_info;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @manage_notifications.
  ///
  /// In en, this message translates to:
  /// **'Manage Notifications'**
  String get manage_notifications;

  /// No description provided for @help_support.
  ///
  /// In en, this message translates to:
  /// **'Help and Support'**
  String get help_support;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get terms;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @confirm_logout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to logout?'**
  String get confirm_logout;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @read_less.
  ///
  /// In en, this message translates to:
  /// **'Read Less'**
  String get read_less;

  /// No description provided for @open_media_library.
  ///
  /// In en, this message translates to:
  /// **'Open Media Library'**
  String get open_media_library;

  /// No description provided for @open_camera.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get open_camera;

  /// No description provided for @qr_code_scanner.
  ///
  /// In en, this message translates to:
  /// **'QR Code Scanner'**
  String get qr_code_scanner;

  /// No description provided for @toggle_flash.
  ///
  /// In en, this message translates to:
  /// **'Toggle Flash'**
  String get toggle_flash;

  /// No description provided for @upload_picture.
  ///
  /// In en, this message translates to:
  /// **'Upload Picture'**
  String get upload_picture;

  /// No description provided for @change_picture.
  ///
  /// In en, this message translates to:
  /// **'Change Picture'**
  String get change_picture;

  /// No description provided for @name_min_length.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters long.'**
  String get name_min_length;

  /// No description provided for @phone_required.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required.'**
  String get phone_required;

  /// No description provided for @valid_phone_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get valid_phone_required;

  /// No description provided for @choose_country_code_required.
  ///
  /// In en, this message translates to:
  /// **'Choose phone country code required.'**
  String get choose_country_code_required;

  /// No description provided for @email_required.
  ///
  /// In en, this message translates to:
  /// **'Email is required.'**
  String get email_required;

  /// No description provided for @valid_email_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get valid_email_required;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Deliverzler'**
  String get appName;

  /// No description provided for @fontFamily.
  ///
  /// In en, this message translates to:
  /// **'Poppins'**
  String get fontFamily;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// No description provided for @screenNotFound.
  ///
  /// In en, this message translates to:
  /// **'Oops! Screen not found!'**
  String get screenNotFound;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goToHome;

  /// No description provided for @pleaseCheckYourDeviceNetwork.
  ///
  /// In en, this message translates to:
  /// **'Please check your device\"s network connection.'**
  String get pleaseCheckYourDeviceNetwork;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @ops_err.
  ///
  /// In en, this message translates to:
  /// **'Oops! Something went wrong!'**
  String get ops_err;

  /// No description provided for @pleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again!'**
  String get pleaseTryAgain;

  /// No description provided for @pleaseTryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'Please try again later!'**
  String get pleaseTryAgainLater;

  /// No description provided for @youAreCurrentlyOffline.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline.'**
  String get youAreCurrentlyOffline;

  /// No description provided for @youAreBackOnline.
  ///
  /// In en, this message translates to:
  /// **'Your are back online.'**
  String get youAreBackOnline;

  /// No description provided for @unauthorizedError.
  ///
  /// In en, this message translates to:
  /// **'Account not found or password invalid'**
  String get unauthorizedError;

  /// No description provided for @forbiddenError.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to access this service'**
  String get forbiddenError;

  /// No description provided for @notFoundError.
  ///
  /// In en, this message translates to:
  /// **'Request page not found. Please contact support for more details.'**
  String get notFoundError;

  /// No description provided for @conflictError.
  ///
  /// In en, this message translates to:
  /// **'The request could not be processed because of conflict in the request. Please try again later.'**
  String get conflictError;

  /// No description provided for @internalError.
  ///
  /// In en, this message translates to:
  /// **'Internal server error. Please contact support for more details.'**
  String get internalError;

  /// No description provided for @serviceUnavailableError.
  ///
  /// In en, this message translates to:
  /// **'The server is temporarily unavailable. Please try again later.'**
  String get serviceUnavailableError;

  /// No description provided for @timeoutError.
  ///
  /// In en, this message translates to:
  /// **'Looks like the server is taking too long to respond. This can be caused by either poor connectivity or an error with our servers. Please try again in a while.'**
  String get timeoutError;

  /// No description provided for @noInternetError.
  ///
  /// In en, this message translates to:
  /// **'No Internet connection. Make sure Wi-Fi or cellular data is turned on, then try again.'**
  String get noInternetError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error occurred!'**
  String get unknownError;

  /// No description provided for @authInvalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Your email is not valid. Please enter a valid email.'**
  String get authInvalidEmailError;

  /// No description provided for @authWrongPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Your password is incorrect. Please try again.'**
  String get authWrongPasswordError;

  /// No description provided for @authUserNotFoundError.
  ///
  /// In en, this message translates to:
  /// **'User with this email doesn\'t exist.'**
  String get authUserNotFoundError;

  /// No description provided for @authUserDisabledError.
  ///
  /// In en, this message translates to:
  /// **'Your account has been disabled. Please contact support.'**
  String get authUserDisabledError;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @operationCanceledByUser.
  ///
  /// In en, this message translates to:
  /// **'Operation was canceled by user'**
  String get operationCanceledByUser;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @thisFieldIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This field is empty'**
  String get thisFieldIsEmpty;

  /// No description provided for @pleaseEnterValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid mobile number'**
  String get pleaseEnterValidNumber;

  /// No description provided for @pleaseEnterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get pleaseEnterValidEmail;

  /// No description provided for @pleaseEnterValidName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid name'**
  String get pleaseEnterValidName;

  /// No description provided for @nameMustBeAtLeast2Letters.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 Letters'**
  String get nameMustBeAtLeast2Letters;

  /// No description provided for @nameMustBeAtMost30Letters.
  ///
  /// In en, this message translates to:
  /// **'Name must be at most 30 Letters'**
  String get nameMustBeAtMost30Letters;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @continue2.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue2;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @oK.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get oK;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @chooseOption.
  ///
  /// In en, this message translates to:
  /// **'Choose Option'**
  String get chooseOption;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @timeout_error.
  ///
  /// In en, this message translates to:
  /// **'Looks like the server is taking to long to respond, this can be caused by either poor connectivity or an error with our servers. Please try again in a while'**
  String get timeout_error;

  /// No description provided for @error_1000.
  ///
  /// In en, this message translates to:
  /// **'App Server Error, please contact support.'**
  String get error_1000;

  /// No description provided for @error_401.
  ///
  /// In en, this message translates to:
  /// **'Account not found or password invalid'**
  String get error_401;

  /// No description provided for @error_403.
  ///
  /// In en, this message translates to:
  /// **'forbidden'**
  String get error_403;

  /// No description provided for @error_404.
  ///
  /// In en, this message translates to:
  /// **'Request page not found please contact support for more details.'**
  String get error_404;

  /// No description provided for @error_479.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please login again'**
  String get error_479;

  /// No description provided for @error_500.
  ///
  /// In en, this message translates to:
  /// **'Internal server error, please contact support for more details.'**
  String get error_500;

  /// No description provided for @error_503.
  ///
  /// In en, this message translates to:
  /// **'Service not available'**
  String get error_503;

  /// No description provided for @error_occurred.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error occurred!'**
  String get error_occurred;

  /// No description provided for @signInToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your account'**
  String get signInToYourAccount;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @emailOrPasswordIsInCorrect.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect. Please try again.'**
  String get emailOrPasswordIsInCorrect;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @profileSettings.
  ///
  /// In en, this message translates to:
  /// **'Profile Settings'**
  String get profileSettings;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @selectYourPreferredLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Your Preferred Language'**
  String get selectYourPreferredLanguage;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Name'**
  String get enterYourName;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @enterYourNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Number'**
  String get enterYourNumber;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @please_enable_location_service.
  ///
  /// In en, this message translates to:
  /// **'Please enable location services, and try again'**
  String get please_enable_location_service;

  /// No description provided for @location_permission_required.
  ///
  /// In en, this message translates to:
  /// **'Without location permission you can\'t deliver orders'**
  String get location_permission_required;

  /// No description provided for @tracking_permission_required.
  ///
  /// In en, this message translates to:
  /// **'Without tracking permission you can\'t deliver orders'**
  String get tracking_permission_required;

  /// No description provided for @location_timeout_error.
  ///
  /// In en, this message translates to:
  /// **'It takes long time, please check your internet connection and try again'**
  String get location_timeout_error;

  /// No description provided for @please_wait.
  ///
  /// In en, this message translates to:
  /// **'Please wait'**
  String get please_wait;

  /// No description provided for @determine_location.
  ///
  /// In en, this message translates to:
  /// **'Please wait until your location is determined.'**
  String get determine_location;

  /// No description provided for @thereAreNoOrders.
  ///
  /// In en, this message translates to:
  /// **'There\"re no orders to be delivered.'**
  String get thereAreNoOrders;

  /// No description provided for @orderUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Order Upcoming'**
  String get orderUpcoming;

  /// No description provided for @orderOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'Order OnTheWay'**
  String get orderOnTheWay;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @deliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver'**
  String get deliver;

  /// No description provided for @showMap.
  ///
  /// In en, this message translates to:
  /// **'Show Map'**
  String get showMap;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetails;

  /// No description provided for @id.
  ///
  /// In en, this message translates to:
  /// **'Id'**
  String get id;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @reasonForCancelingTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Reason for canceling the order'**
  String get reasonForCancelingTheOrder;

  /// No description provided for @typeYourNote.
  ///
  /// In en, this message translates to:
  /// **'Type your note'**
  String get typeYourNote;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @cancelTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel the order?'**
  String get cancelTheOrder;

  /// No description provided for @doYouWantToDeliverTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Do you want to Deliver the order?'**
  String get doYouWantToDeliverTheOrder;

  /// No description provided for @doYouWantToConfirmTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Do you want to Confirm the order?'**
  String get doYouWantToConfirmTheOrder;

  /// No description provided for @youCanNotProceedThisOrder.
  ///
  /// In en, this message translates to:
  /// **'You can\"t proceed this order!'**
  String get youCanNotProceedThisOrder;

  /// No description provided for @youCanOnlyProceedOrdersYouDelivering.
  ///
  /// In en, this message translates to:
  /// **'You can only proceed orders that you\"re delivering.'**
  String get youCanOnlyProceedOrdersYouDelivering;

  /// No description provided for @arrivedLocation.
  ///
  /// In en, this message translates to:
  /// **'Arrived Location!'**
  String get arrivedLocation;

  /// No description provided for @youAreCloseToLocationArea.
  ///
  /// In en, this message translates to:
  /// **'You\"re close to location area. Order delivery confirmation has enabled.'**
  String get youAreCloseToLocationArea;

  /// No description provided for @searchForAPlace.
  ///
  /// In en, this message translates to:
  /// **'Search for a place...'**
  String get searchForAPlace;

  /// No description provided for @myCurrentLocation.
  ///
  /// In en, this message translates to:
  /// **'My current location'**
  String get myCurrentLocation;

  /// No description provided for @pleaseSearchForLocation.
  ///
  /// In en, this message translates to:
  /// **'Please search for the location!'**
  String get pleaseSearchForLocation;

  /// No description provided for @userHasNotProvidedLocation.
  ///
  /// In en, this message translates to:
  /// **'User hasn\'t provided his location point.'**
  String get userHasNotProvidedLocation;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @about_us.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get about_us;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @submitNewChanges.
  ///
  /// In en, this message translates to:
  /// **'Submit New Changes'**
  String get submitNewChanges;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @confirm_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to delete your account?'**
  String get confirm_delete_account;

  /// No description provided for @takeAPhoto.
  ///
  /// In en, this message translates to:
  /// **'take a photo'**
  String get takeAPhoto;

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get pickFromGallery;

  /// No description provided for @howCanWeHelp.
  ///
  /// In en, this message translates to:
  /// **'How can We help?'**
  String get howCanWeHelp;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @contactUsBy.
  ///
  /// In en, this message translates to:
  /// **'Contact us By:'**
  String get contactUsBy;

  /// No description provided for @orFillTheseInfo.
  ///
  /// In en, this message translates to:
  /// **'Or fill these information\'s'**
  String get orFillTheseInfo;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @supportDesc.
  ///
  /// In en, this message translates to:
  /// **'Safety center, Support, Get help and give feedback and Privacy policy'**
  String get supportDesc;

  /// No description provided for @validateField.
  ///
  /// In en, this message translates to:
  /// **'please fill The field'**
  String get validateField;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @feedback_success_message.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been submitted successfully.'**
  String get feedback_success_message;

  /// No description provided for @app_developer.
  ///
  /// In en, this message translates to:
  /// **'App Developer'**
  String get app_developer;

  /// No description provided for @choose_map.
  ///
  /// In en, this message translates to:
  /// **'Choose Map'**
  String get choose_map;

  /// No description provided for @show_qr.
  ///
  /// In en, this message translates to:
  /// **'Show QR'**
  String get show_qr;

  /// No description provided for @hide_qr.
  ///
  /// In en, this message translates to:
  /// **'Hide QR'**
  String get hide_qr;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Re-Generate'**
  String get regenerate;

  /// No description provided for @about_scan.
  ///
  /// In en, this message translates to:
  /// **'About scan qr code'**
  String get about_scan;

  /// No description provided for @show_voucher.
  ///
  /// In en, this message translates to:
  /// **'Show voucher qr code to our staff at the cashier'**
  String get show_voucher;

  /// No description provided for @sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Sent successfully'**
  String get sent_successfully;

  /// No description provided for @message_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Message sent successfully'**
  String get message_sent_successfully;

  /// No description provided for @brands_included.
  ///
  /// In en, this message translates to:
  /// **'Brands Included'**
  String get brands_included;

  /// No description provided for @opening_days.
  ///
  /// In en, this message translates to:
  /// **'Opening days:'**
  String get opening_days;

  /// No description provided for @opening_times.
  ///
  /// In en, this message translates to:
  /// **'Opening times:'**
  String get opening_times;

  /// No description provided for @no_data_found.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get no_data_found;

  /// No description provided for @no_rewards_found.
  ///
  /// In en, this message translates to:
  /// **'No rewards found'**
  String get no_rewards_found;

  /// No description provided for @no_brands_found.
  ///
  /// In en, this message translates to:
  /// **'No brands found'**
  String get no_brands_found;

  /// No description provided for @no_details_found.
  ///
  /// In en, this message translates to:
  /// **'No details found'**
  String get no_details_found;

  /// No description provided for @all_brands.
  ///
  /// In en, this message translates to:
  /// **'All Brands'**
  String get all_brands;

  /// No description provided for @ends_on.
  ///
  /// In en, this message translates to:
  /// **'Ends on'**
  String get ends_on;

  /// No description provided for @shop_anytime_anywhere.
  ///
  /// In en, this message translates to:
  /// **'Shop Anytime, Anywhere!'**
  String get shop_anytime_anywhere;

  /// No description provided for @explore_endless_options.
  ///
  /// In en, this message translates to:
  /// **'Explore endless options and enjoy seamless online shopping directly from our app—convenience at your fingertips!'**
  String get explore_endless_options;

  /// No description provided for @valid_until.
  ///
  /// In en, this message translates to:
  /// **'Valid Until:'**
  String get valid_until;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @valid.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get valid;

  /// No description provided for @no_offers_found.
  ///
  /// In en, this message translates to:
  /// **'No Offers & News found'**
  String get no_offers_found;

  /// No description provided for @silver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get silver;

  /// No description provided for @gold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get gold;

  /// No description provided for @platinum.
  ///
  /// In en, this message translates to:
  /// **'Platinum'**
  String get platinum;

  /// No description provided for @diamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get diamond;

  /// No description provided for @do_you_want_to_receive_notifications.
  ///
  /// In en, this message translates to:
  /// **'Do You Want to Receive Notifications?'**
  String get do_you_want_to_receive_notifications;

  /// No description provided for @you_will_receive_notifications_for.
  ///
  /// In en, this message translates to:
  /// **'YOU WILL RECEIVE NOTIFICATIONS FOR'**
  String get you_will_receive_notifications_for;

  /// No description provided for @nearby_favorite_stores.
  ///
  /// In en, this message translates to:
  /// **'Nearby Favorite Stores'**
  String get nearby_favorite_stores;

  /// No description provided for @exclusive_rewards_and_coupons.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Rewards And Coupons'**
  String get exclusive_rewards_and_coupons;

  /// No description provided for @special_offers.
  ///
  /// In en, this message translates to:
  /// **'Special Offers'**
  String get special_offers;

  /// No description provided for @turn_notifications_on.
  ///
  /// In en, this message translates to:
  /// **'Turn Notifications On'**
  String get turn_notifications_on;

  /// No description provided for @no_profile_data_found.
  ///
  /// In en, this message translates to:
  /// **'no profile data found'**
  String get no_profile_data_found;

  /// No description provided for @no_history_found.
  ///
  /// In en, this message translates to:
  /// **'no history found'**
  String get no_history_found;

  /// Select a rating (4)
  ///
  /// In en, this message translates to:
  /// **'Select a rating ({ratingCount})'**
  String select_rating(String ratingCount);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notification_details.
  ///
  /// In en, this message translates to:
  /// **'Notification Details'**
  String get notification_details;

  /// No description provided for @no_notifications_found.
  ///
  /// In en, this message translates to:
  /// **'No Notifications Found'**
  String get no_notifications_found;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark All As Read'**
  String get markAllAsRead;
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
