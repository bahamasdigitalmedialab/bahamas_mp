class LocalKeys {
  LocalKeys._();

  static final LocalKeys _instance = LocalKeys._();

  static LocalKeys get instance => _instance;

  final String accessToken = "token";
  final String isLoggedIn = "isLoggedIn";

  final String studentMobileNumber = "studentMobileNumber";
  final String studentPassword = "studentPassword";
  final String parentMobileNumber = "parentMobileNumber";
  final String parentPassword = "parentPassword";
  final String rememberMeStudent = "rememberMeStudent";
  final String rememberMeParent = "rememberMeParent";
  final String currentRoute = "currentRoute";
  final String countryCode = "countryCode";
  final String userRole = "userRole";
  final String fcmToken = "fcmToken";
}
