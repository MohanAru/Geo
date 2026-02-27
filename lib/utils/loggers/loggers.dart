import 'dart:developer' as developer;

import 'package:geolocationpro/utils/extensions/map_on_options.dart';

abstract class LoggerFactory {
  void info(String message);
  void debug(String message);
  void withWhite(String message);
  void error(String errorMessage, {StackTrace? stackTrace});
}

class LoggerV implements LoggerFactory {
  @override
  void debug(String message) {
    // log("[debug]::::$message");
    developer.log("\x1B[32m [debug]::::$message \x1B[0m");
  }

  @override
  void error(String errorMessage, {StackTrace? stackTrace}) {
    developer.log("\x1B[31m [error]::::$errorMessage \x1B[0m");
    stackTrace?.mapOpt(
      (st) => developer.log("\x1B[31m stackTrace -------> $stackTrace"),
    );
  }

  @override
  void info(String message) {
    developer.log("\x1B[33m [log]::::$message \x1B[0m");
  }

  @override
  void withWhite(String message) {
    developer.log("\x1B[37m [log]::::$message \x1B[0m");
  }
}

final logger = LoggerV();
