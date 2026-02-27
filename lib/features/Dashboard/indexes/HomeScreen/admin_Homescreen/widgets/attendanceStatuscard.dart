import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/common/commonDialogueBox.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/core/services/locationService.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAttendanceScreens/attendanceApprAdmin.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';
import 'package:geolocationpro/features/home_screen/components/timer_icon.dart';
import 'package:geolocationpro/models/location_poinst.dart';
import 'package:geolocationpro/providers/checkIn_outProvider.dart';
import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
import 'package:geolocationpro/providers/locationProvider.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';
import 'package:intl/intl.dart';

final checkInPlaceProvider = FutureProvider.family<LocationMeta, LocationPoint>(
  (ref, point) async {
    final service = LocationService();
    return service.resolveAddress(point.latitude, point.longitude);
  },
);

class AttendanceCard extends ConsumerStatefulWidget {
  const AttendanceCard({super.key, required this.attendance});
  final Attendance attendance;

  @override
  ConsumerState<AttendanceCard> createState() => _AttendanceCardState();
}

class _AttendanceCardState extends ConsumerState<AttendanceCard> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final locations = ref.watch(locationListProvider);
    final checkInState = ref.watch(checkInStateProvider);

    /// ----------------------------
    /// UI EVENT LISTENER (UNCHANGED)
    /// ----------------------------
    ref.listen<CheckInUiEvent?>(checkInUiEventProvider, (
      previous,
      event,
    ) async {
      if (!mounted || event == null || previous == event) return;

      switch (event) {
        case CheckInUiEvent.checkInSuccess:
          showCustomToast(
            context: context,
            message: "Checked-in successfully",
            type: ToastType.success,
          );
          break;

        case CheckInUiEvent.checkOutSuccess:
          showCustomToast(
            context: context,
            message: "Checked-out successfully",
            type: ToastType.success,
          );
          break;

        case CheckInUiEvent.permissionDenied:
          showCustomToast(
            context: context,
            message: "Please enable location permission",
            type: ToastType.warning,
          );
          break;

        case CheckInUiEvent.checkInFailed:
          showCustomToast(
            context: context,
            message: "Check-in / Check-out failed. Try again",
            type: ToastType.error,
          );
          break;

        case CheckInUiEvent.requestCheckoutConfirmation:
          final confirm = await showCheckoutConfirmDialog(context);
          if (confirm && mounted) {
            await ref.read(checkInStateProvider.notifier).confirmCheckout();
          }
          break;
      }

      ref.read(checkInUiEventProvider.notifier).state = null;
    });

    /// ----------------------------
    /// DERIVED DATA (FIXED)
    /// ----------------------------
    final bool isCheckedIn = checkInState is AsyncData<bool>
        ? checkInState.value
        : false;

    final startPoint = locations.isNotEmpty ? locations.first : null;

    /// checkout only exists when NOT checked-in
    final endPoint = (!isCheckedIn && locations.length > 1)
        ? locations.last
        : null;

    final DateTime? startTime = startPoint?.timestamp;
    final DateTime? endTime = endPoint?.timestamp;

    final Duration duration = (startTime != null)
        ? (isCheckedIn
              ? DateTime.now().difference(startTime)
              : (endTime != null
                    ? endTime.difference(startTime)
                    : Duration.zero))
        : Duration.zero;

    final scheme = Theme.of(context).colorScheme;

    /// ----------------------------
    /// UI
    /// ----------------------------
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isCheckedIn
              ? [scheme.primary, Palette.primary.withOpacity(0.85)]
              : [scheme.primary, Palette.primary.withOpacity(0.85)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: checkInState.when(
            error: (e, _) => _errorCard(context, e.toString()),
            loading: () => _content(
              context,
              ref,
              isCheckedIn,
              startTime,
              endTime,
              duration,
              isLoading: true,
            ),
            data: (_) => _content(
              context,
              ref,
              isCheckedIn,
              startTime,
              endTime,
              duration,
              isLoading: false,
            ),
          ),
        ),
      ),
    );
  }

  String locationKeyFromPoint(LocationPoint point) {
    return "${point.latitude},${point.longitude}";
  }

  Widget _content(
    BuildContext context,
    WidgetRef ref,
    bool isCheckedIn,
    DateTime? startTime,
    DateTime? endTime,
    Duration duration, {
    required bool isLoading,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final locations = ref.watch(locationListProvider);

    /// ✅ SAFE access
    final LocationPoint? checkInPoint = locations.isNotEmpty
        ? locations.first
        : null;

    final double? altitude = locations.isNotEmpty
        ? locations.first.altitude
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ⏱ Timer
        const PunchTimerText(),
        UIHelper.verticalSpaceSmall(),
        // TextButton(
        //   onPressed: () {
        //     ref.read(locationListProvider.notifier).deleteAllLocations();
        //   },
        //   child: Text(
        //     "Delete All Locations",
        //     style: AppTheme.bodycontentStyle(context),
        //   ),
        // ),

        /// ================= Punch Info =================
        Consumer(
          builder: (context, ref, _) {
            final punchStatus = ref.watch(punchStatusProvider);
            final formatter = DateFormat('hh:mm a');

            final punchIn = punchStatus.firstPunchInTime != null
                ? formatter.format(punchStatus.firstPunchInTime!)
                : "00:00";

            final punchOut = punchStatus.punchOutTime != null
                ? formatter.format(punchStatus.punchOutTime!)
                : "00:00";

            final total = punchStatus.elapsed;
            final totalTime =
                "${total.inHours.toString().padLeft(2, '0')}:"
                "${(total.inMinutes % 60).toString().padLeft(2, '0')}";

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TimerIconWidget(
                  image: assetSvgImgs.time1,
                  time: punchIn,
                  description: "Punch In",
                ),
                TimerIconWidget(
                  image: assetSvgImgs.time2,
                  time: punchOut,
                  description: "Punch Out",
                ),
                TimerIconWidget(
                  image: assetSvgImgs.time3,
                  time: totalTime,
                  description: "Total Hours",
                ),
              ],
            );
          },
        ),

        UIHelper.verticalSpaceLarge(),

        /// ================= ACTION =================
        _ActionButton(isCheckedIn: isCheckedIn, isLoading: isLoading),
        UIHelper.verticalSpaceLarge(),

        /// ================= STATUS =================
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isCheckedIn ? "Shift" : "Shift",
              style: AppTheme.headingStyle(
                context,
              ).copyWith(color: scheme.onPrimary),
            ),
            InkWell(
              onTap: () {
                ref.read(checkInStateProvider.notifier).ensureTrackingHealthy();
                ref.read(locationListProvider.notifier).refreshFromPrefs();
              },
              child: Icon(Icons.autorenew, size: 20, color: scheme.onPrimary),
            ),
            // const SizedBox(width: 8),
            _statusChip(context, isCheckedIn),
          ],
        ),

        const SizedBox(height: 16),

        /// ================= CHECK-IN =================
        if (startTime != null) ...[
          _infoRow(
            context,
            Icons.login,
            "Check-in",
            _formatAttendanceDateTime(startTime),
          ),
          const SizedBox(height: 8),
          if (checkInPoint != null) CheckInLocationText(point: checkInPoint),
        ],
        if (checkInPoint != null) ...[
          const SizedBox(height: 8),
          _infoRow(
            context,
            Icons.location_on,
            "Check-in Location",
            "Lat :${checkInPoint.latitude.toStringAsFixed(3)}, Long : ${checkInPoint.longitude.toStringAsFixed(3)}",
          ),
        ],

        /// ================= ALTITUDE =================
        if (altitude != null && altitude != 0)
          _infoRow(
            context,
            Icons.alt_route,
            "Altitude",
            "${altitude.toStringAsFixed(1)} m",
          ),

        /// ================= CHECK-OUT =================
        if (!isCheckedIn && endTime != null) ...[
          const SizedBox(height: 12),
          _infoRow(
            context,
            Icons.logout,
            "Check-out",
            _formatAttendanceDateTime(endTime),
          ),
        ],

        const SizedBox(height: 12),

        /// ================= WORKED =================
        if (startTime != null)
          _infoRow(context, Icons.timer, "Worked", _formatDuration(duration)),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _statusChip(BuildContext context, bool active) {
    final scheme = Theme.of(context).colorScheme;

    final gradient = active
        ? const LinearGradient(colors: [Color(0xff00C853), Color(0xff64DD17)])
        : const LinearGradient(colors: [Color(0xffFF5252), Color(0xffFF1744)]);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: active
                ? Colors.green.withOpacity(0.35)
                : Colors.red.withOpacity(0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            active ? "Active" : "Inactive",
            style: AppTheme.bodyTitle(
              context,
            ).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _errorCard(BuildContext context, String error) {
    return Text(
      error,
      style: AppTheme.bodycontentStyle(
        context,
      ).copyWith(color: Theme.of(context).colorScheme.onPrimary),
    );
  }

  String _formatDuration(Duration d) =>
      "${d.inHours.toString().padLeft(2, '0')}:"
      "${(d.inMinutes % 60).toString().padLeft(2, '0')}";

  String _formatAttendanceDateTime(DateTime t) {
    const months = [
      'JAN',
      'FEB',
      'MAR',
      'APR',
      'MAY',
      'JUN',
      'JUL',
      'AUG',
      'SEP',
      'OCT',
      'NOV',
      'DEC',
    ];

    const days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

    final yy = t.year.toString();
    final month = months[t.month - 1];
    final date = t.day.toString().padLeft(2, '0');
    final day = days[t.weekday - 1];
    final time =
        "${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}";

    return "$yy-$month-$date-$day  $time";
  }
}

class PunchSummaryView extends ConsumerWidget {
  const PunchSummaryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final punch = ref.watch(punchStatusProvider);

    // Nothing to show until first punch-in
    if (punch.punchInTime == null) return const SizedBox.shrink();

    String formatTime(DateTime time) {
      final h = time.hour % 12 == 0 ? 12 : time.hour % 12;
      final m = time.minute.toString().padLeft(2, '0');
      final amPm = time.hour >= 12 ? "PM" : "AM";
      return "$h:$m $amPm";
    }

    String formatDuration(Duration d) {
      return "${d.inHours.toString().padLeft(2, '0')}:"
          "${(d.inMinutes % 60).toString().padLeft(2, '0')}:"
          "${(d.inSeconds % 60).toString().padLeft(2, '0')}";
    }

    return Row(
      children: [
        /// ✅ Punch In (always visible once available)
        _PunchMiniTile(
          icon: Icons.login,
          label: "Punch In",
          value: formatTime(punch.punchInTime!),
        ),

        /// ✅ Punch Out (show only after checkout)
        if (!punch.isPunchedIn && punch.punchOutTime != null)
          _PunchMiniTile(
            icon: Icons.logout,
            label: "Punch Out",
            value: formatTime(punch.punchOutTime!),
          ),

        /// ✅ Total Duration
        _PunchMiniTile(
          icon: Icons.timer,
          label: "Total",
          value: formatDuration(punch.elapsed),
        ),
      ],
    );
  }
}

class _PunchMiniTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _PunchMiniTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: scheme.onPrimary),
          const SizedBox(height: 4),

          Text(
            label,
            style: AppTheme.bodycontentStyle(
              context,
            ).copyWith(color: scheme.onPrimary.withOpacity(0.75), fontSize: 11),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 2),

          Text(
            value,
            style: AppTheme.bodyTitle(context).copyWith(
              color: scheme.onPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class PunchTimerText extends ConsumerWidget {
  const PunchTimerText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final elapsed = ref.watch(punchStatusProvider.select((s) => s.elapsed));

    final formatted = [
      elapsed.inHours.toString().padLeft(2, '0'),
      (elapsed.inMinutes % 60).toString().padLeft(2, '0'),
      (elapsed.inSeconds % 60).toString().padLeft(2, '0'),
    ].join(':');

    return Center(
      child: Text(
        formatted,
        style: AppTheme.headingStyle(context).copyWith(
          color: Palette.whiteColor,
          fontWeight: FontWeight.bold,
          fontSize: 32,
        ),
      ),
    );
  }
}

class CheckInLocationText extends ConsumerWidget {
  const CheckInLocationText({super.key, required this.point});

  final LocationPoint point;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeAsync = ref.watch(
      reverseGeocodeProvider("${point.latitude},${point.longitude}"),
    );

    return placeAsync.when(
      loading: () => _infoRow(
        context,
        Icons.place,
        "Check-in Place",
        "Resolving location…",
      ),
      error: (_, __) => _infoRow(
        context,
        Icons.place,
        "Check-in Place",
        "Location unavailable",
      ),
      data: (place) => _infoRow(
        context,
        Icons.place,
        "Check-in Place",
        place.address.isNotEmpty ? place.address : place.placeName,
      ),
    );
  }
}

class _ActionButton extends ConsumerWidget {
  const _ActionButton({required this.isCheckedIn, required this.isLoading});

  final bool isCheckedIn;
  final bool isLoading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              backgroundColor: scheme.surface,
              foregroundColor: isCheckedIn ? scheme.error : scheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: isLoading ? 0 : 1,
            ),
            onPressed: isLoading
                ? null
                : () async {
                    final notifier = ref.read(checkInStateProvider.notifier);

                    await notifier.setCheckIn(!isCheckedIn);
                    ref.read(locationListProvider.notifier).refreshFromPrefs();
                  },
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: isLoading ? 0.0 : 1.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(isCheckedIn ? Icons.logout : Icons.login, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    isCheckedIn ? "CHECK-OUT" : "CHECK-IN",
                    style: AppTheme.buttonTextStyle(context),
                  ),
                ],
              ),
            ),
          ),

          if (isLoading) ...[
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    color: scheme.surface.withOpacity(0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isCheckedIn ? scheme.error : scheme.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

Widget _infoRow(
  BuildContext context,
  IconData icon,
  String label,
  String value,
) {
  final scheme = Theme.of(context).colorScheme;

  return Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ICON (fixed, aligned to top)
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 18, color: scheme.onPrimary),
        ),

        const SizedBox(width: 10),

        /// TEXT COLUMN
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LABEL
              Text(
                label,
                style: AppTheme.bodycontentStyle(context).copyWith(
                  color: scheme.onPrimary.withOpacity(0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 2),

              /// VALUE
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.bodyTitle(context).copyWith(
                  color: scheme.onPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
