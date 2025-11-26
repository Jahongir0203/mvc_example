abstract class AppEnv {
  static const String baseUrl = String.fromEnvironment("API_BASE_URL");
  static const String sentryDSN = String.fromEnvironment("SENTRY_DSN");

  static const bool devMode = bool.fromEnvironment("DEV_MODE");
  static const bool onlyPortrait = bool.fromEnvironment("ONLY_PORTRAIT");
}
