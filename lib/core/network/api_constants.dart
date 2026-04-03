class ApiConstants {
  static const String apiBaseUrl = 'https://reckit.com/api/';

  //-----------------EndPoints-----------------//
  static const String login = 'customer/login';
  static const String register = 'register';
  static const String verifyOtp = 'verify-otp';
  static const String resendOtp = 'resend-otp';
  static const String completeProfile = 'complete-profile';
  static const String deleteAccount = 'customer/delete';
  static const String getAllCountries = 'countries';
  static const String getLastBranchVisit = 'customer/last-order-in-branch';
  static const String getQrData = 'customer/qr-code';
  static const String getAllBrands = 'brands';
  static const String getBrandById = 'brands';
  static const String getAllNews = 'news';
  static const String getNewsById = 'news';
  static const String getAllRewards = 'customer/rewards';
  static const String getHistory = 'history';
  static const String getPointSchema = 'point-schema';
  static const String getCityByCountryId = 'countries/cities';
  static const String getProfile = 'customer/profile';
  static const String editProfile = 'customer/profile/edit';
  static const String getAboutUs = 'pages/about-us';
  static const String getPrivacyPolicy = 'pages/privacy-policy';
  static const String getTermsAndConditions = 'pages/terms-and-conditions';
  static const String getPointsScheme = 'pages/points-scheme';
  static const String getFaqs = 'faqs';
  static const String contactUs = 'contact-us';
  static const String sendGlobalFeedback = 'feedback';
  static const String sendBranchFeedback = 'feedback';
  static const String getNotifications = 'notifications';
  static const String getUnReadNotificationsCount =
      'notifications/unread-count';
  static const String markNotificationAsRead = 'notifications';
  static const String markAllNotificationsAsRead =
      'notifications/mark-all-read';
}

class ApiErrors {
  static const String badRequestError = 'badRequestError';
  static const String noContent = 'noContent';
  static const String forbiddenError = 'forbiddenError';
  static const String unauthorizedError = 'unauthorizedError';
  static const String notFoundError = 'notFoundError';
  static const String conflictError = 'conflictError';
  static const String internalServerError = 'internalServerError';
  static const String unprocessableContentError = 'unprocessableContentError';
  static const String unknownError = 'unknownError';
  static const String timeoutError = 'timeoutError';
  static const String defaultError = 'defaultError';
  static const String cacheError = 'cacheError';
  static const String noInternetError = 'noInternetError';
  static const String loadingMessage = 'loading_message';
  static const String retryAgainMessage = 'retry_again_message';
  static const String ok = 'Ok';
}
