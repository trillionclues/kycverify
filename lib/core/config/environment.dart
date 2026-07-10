enum Environment { dev, mock, prod }

class EnvironmentConfig {
  final Environment environment;
  final bool useMockBackend;

  const EnvironmentConfig._({
    required this.environment,
    required this.useMockBackend,
  });
  
  static const dev = EnvironmentConfig._(environment: Environment.dev, useMockBackend: true);
  static const mock = EnvironmentConfig._(environment: Environment.mock, useMockBackend: true);
  static const prod = EnvironmentConfig._(environment: Environment.prod, useMockBackend: false);
}
