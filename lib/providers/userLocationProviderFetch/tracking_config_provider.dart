import 'package:flutter_background_geolocation/flutter_background_geolocation.dart'
    as bg;
import 'package:flutter_riverpod/flutter_riverpod.dart';

final trackingConfigProvider = Provider<bg.Config>((ref) {
  return bg.Config(
    debug: true,

    /// Accuracy & movement
    desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
    distanceFilter: 30,
    disableElasticity: true,
    elasticityMultiplier: 0,
    speedJumpFilter: 300,

    /// Lifecycle
    stopOnTerminate: false,
    startOnBoot: true,
    enableHeadless: true,

    /// Background health
    preventSuspend: true,
    heartbeatInterval: 60,

    /// Native persistence + sync
    // url: "https://api.yourserver.com/location/bulk",
    method: "POST",
    // persistMode: bg.Config.PERSIST_MODE_LOCATION,
    // autoSync: true,
    // batchSync: true,
    maxBatchSize: 50,
    maxDaysToPersist: 7,
    url: null,
    autoSync: false,
    batchSync: false,
    persistMode: bg.Config.PERSIST_MODE_NONE,

    /// Metadata attached to EACH location
    extras: {"app": "HRM", "env": "production"},

    /// Android foreground service
    foregroundService: true,
    notification: bg.Notification(
      title: "Tracking Active",
      text: "Location tracking enabled",
      channelId: "tracking_channel",
      channelName: "Location Tracking",
      priority: bg.Config.NOTIFICATION_PRIORITY_LOW,
      sticky: true,
    ),
  );
});
