import 'dart:developer' as developer;

enum LogLevel { debug, info, warning, error }

class AppLogger {
  final String tag;
  const AppLogger(this.tag);

  void debug(String message) => _log(LogLevel.debug, message);
  void info(String message) => _log(LogLevel.info, message);
  void warning(String message) => _log(LogLevel.warning, message);
  void error(String message, [Object? error, StackTrace? stackTrace]) {
    developer.log(
      message,
      name: tag,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }

  void _log(LogLevel level, String message) {
    developer.log(message, name: tag, level: _levelValue(level));
  }

  int _levelValue(LogLevel level) => switch (level) {
    LogLevel.debug => 500,
    LogLevel.info => 800,
    LogLevel.warning => 900,
    LogLevel.error => 1000,
  };
}


// Usage
// static const _log = AppLogger('KycVerification');
// _log.info()