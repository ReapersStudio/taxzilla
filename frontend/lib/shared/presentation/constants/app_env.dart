class AppEnv {
  static const String env = String.fromEnvironment('ENV');

  static const bool isStag = env == 'stag';

  static const bool isProd = env == 'prod';
}
