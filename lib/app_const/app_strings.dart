class AppStrings {
  static final AppStrings instance = AppStrings._internal();

  AppStrings._internal();

  factory AppStrings() => instance;
  static String appName = "Supabase Demo";
  static String noInternetMsg = "Please check your internet connection";
  static String somethingWentWrong= "Something went wrong";
  static String serverNotRespond = "Server not responding!! Please try again later";
  static String fieldCanNotBeEmpty = "Field can't be empty";
  static String validEmailMsg = "Please enter valid email address";
  static String validFullNameMsg = "Please enter valid full name";

  static String enterYourFullName = "Enter your full name";
  static String enterYourEmail = "Enter your email";
  static String enterYourPassword = "Enter your password";
  static String login = "Login";
  static String doNotHaveAnAccount = "Don't have an account? Register";
  static String loginFailed = "Login failed";

  static String register = "Register";

}
