const String baseUrl = "http://147.93.155.26/api/"; //  DEVELOPMENT
// const String baseUrl = "http://147.93.155.26:8050/api/"; //  DEVELOPMENT
const String mediaBaseUrl = "http://147.93.155.26/"; //  DEVELOPMENT

// Dynamic URL generator
Uri getUrl(String url, Map<String, dynamic>? queryParameters) {
  return Uri.parse(url).replace(
    queryParameters: queryParameters,
  );
}

///AUTH
const String urlLogin = "${baseUrl}login";
const String urlSendOtp = "${baseUrl}send-otp";
const String urlRegister = "${baseUrl}register-store";
const String urlGetProfile = "${baseUrl}get-profile";
