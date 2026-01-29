const String baseUrl = "http://receiptsync.org/api/"; //  DEVELOPMENT
// const String baseUrl = "http://147.93.155.26:8050/api/"; //  DEVELOPMENT
const String mediaBaseUrl = "http://receiptsync.org/"; //  DEVELOPMENT

// Dynamic URL generator
Uri getUrl(String url, Map<String, dynamic>? queryParameters) {
  return Uri.parse(url).replace(queryParameters: queryParameters);
}

///AUTH
const String urlLogin = "${baseUrl}login/";

const String urlPrivacy = "${mediaBaseUrl}privacy_policy/";

const String urlSocialLogin = "${baseUrl}social_login/";
const String urlRegister = "${baseUrl}register/";
const String urlGetProfile = "${baseUrl}get_profile/";
const String urlExtractReceiptData = "${baseUrl}scan_image_and_extract_data/";
const String urlExportToExcel = "${baseUrl}export_to_excel/";
const String urlConnectGoogleAccount = "${baseUrl}connect_google_account/";
const String urlGetReceipts = "${baseUrl}get_reciept_history/";
const String urlDeleteReceipts = "${baseUrl}delete_receipt/";
const String urlGetCategories = "${baseUrl}get_categories/";
const String urlSaveCurrency = "${baseUrl}save_currency_code/";
const String urlGetInsights = "${baseUrl}get_insights/";
const String urlSaveNotificationStatus = "${baseUrl}update_notification_status/";
const String urlSendOtp = "${baseUrl}send_email_otp/";
const String urlForgotPassword = "${baseUrl}forgot_password/";
const String urlSaveQuesAns = "${baseUrl}save_Q_and_A/";
const String urlSaveSubscription = "${baseUrl}save_subscription/";
const String urlgetSubscription = "${baseUrl}subscription_status/";
const String urlDeleteAccount = "${baseUrl}delete_account/";
const String urlHelpCenter = "${baseUrl}send_support_mail/";
