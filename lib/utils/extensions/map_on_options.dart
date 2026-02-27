import 'package:geolocationpro/utils/loggers/loggers.dart';

extension MapOpt<T> on T? {
  V? mapOpt<V>(V Function(T) constructor) {
    logger.debug('running map');
    final a = this;
    logger.debug('optional value is $a');

    if (a == null) {
      return null;
    } else {
      return constructor(a);
    }
  }
}
