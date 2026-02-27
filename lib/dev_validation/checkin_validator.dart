import 'site_config.dart';
import 'geo_math.dart';

enum CheckInStatus { approved, pending, outside }

class CheckInValidationResult {
  final CheckInStatus status;
  final String reason;

  CheckInValidationResult(this.status, this.reason);
}

class CheckInValidator {
  static CheckInValidationResult validate({
    required double userLat,
    required double userLng,
    required double altitude,
    required SiteConfig site,
  }) {
    // 🔹 1. STRICT POLYGON CHECK (CABINET / OFFICE)
    final insidePolygon = isPointInsidePolygon(userLat, userLng, site.polygon);

    if (!insidePolygon) {
      return CheckInValidationResult(
        CheckInStatus.outside,
        "Outside office polygon",
      );
    }

    // 🔹 2. CIRCLE CHECK (RADAR / PRECISION)
    final distance = distanceInMeters(
      userLat,
      userLng,
      site.circleLat,
      site.circleLng,
    );

    // 🔹 3. ALTITUDE CHECK (ESCALATION)
    final altitudeMismatch =
        altitude < site.minAltitude || altitude > site.maxAltitude;

    if (distance <= site.radiusMeters && !altitudeMismatch) {
      return CheckInValidationResult(
        CheckInStatus.approved,
        "Inside office polygon & circle",
      );
    }

    if (altitudeMismatch) {
      return CheckInValidationResult(
        CheckInStatus.pending,
        "Inside polygon, altitude mismatch",
      );
    }

    // 🔹 4. Inside polygon but outside circle
    return CheckInValidationResult(
      CheckInStatus.pending,
      "Inside polygon, outside circle",
    );
  }
}
