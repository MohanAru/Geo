import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/providers/shared_prefs_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final punchStatusProvider =
    StateNotifierProvider<PunchStatusNotifier, PunchStatus>(
      (ref) => PunchStatusNotifier(ref),
    );

class PunchStatus {
  final bool isPunchedIn;
  final Duration elapsed;
  final DateTime? punchInTime;
  final DateTime? punchOutTime;
  final DateTime? firstPunchInTime;

  PunchStatus({
    required this.isPunchedIn,
    required this.elapsed,
    this.punchInTime,
    this.punchOutTime,
    this.firstPunchInTime,
  });

  PunchStatus copyWith({
    bool? isPunchedIn,
    Duration? elapsed,
    DateTime? punchInTime,
    DateTime? punchOutTime,
    DateTime? firstPunchInTime,
  }) {
    return PunchStatus(
      isPunchedIn: isPunchedIn ?? this.isPunchedIn,
      elapsed: elapsed ?? this.elapsed,
      punchInTime: punchInTime ?? this.punchInTime,
      punchOutTime: punchOutTime ?? this.punchOutTime,
      firstPunchInTime: firstPunchInTime ?? this.firstPunchInTime,
    );
  }
}

class PunchStatusNotifier extends StateNotifier<PunchStatus> {
  final Ref ref;
  Timer? _timer;
  SharedPreferences? _prefs;

  PunchStatusNotifier(this.ref)
    : super(PunchStatus(isPunchedIn: false, elapsed: Duration.zero)) {
    _init(); // ✅ Load prefs safely
  }

  Future<void> _init() async {
    _prefs = await ref.read(sharedPrefsProvider.future);
    await loadPunchState();
  }

  SharedPreferences get prefs => _prefs!;

  /// ---------------- LOAD STATE ----------------
  Future<void> loadPunchState() async {
    final isPunchedIn = prefs.getBool('isPunchedIn') ?? false;
    final elapsedSeconds = prefs.getInt('elapsed') ?? 0;
    final punchInTimestamp = prefs.getInt('punchInTime');
    final firstPunchInTimestamp = prefs.getInt('firstPunchInTime');
    final lastSaved = prefs.getInt('lastSavedTime');

    Duration elapsed = Duration(seconds: elapsedSeconds);

    DateTime? punchInTime = punchInTimestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(punchInTimestamp)
        : null;

    DateTime? firstPunchInTime = firstPunchInTimestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(firstPunchInTimestamp)
        : null;

    /// ⭐ RESET IF NOT SAME DAY
    if (punchInTime != null && !_isSameDay(punchInTime, DateTime.now())) {
      await _resetForNewDay();
      return;
    }

    /// Resume timer if still punched in
    if (isPunchedIn && lastSaved != null) {
      final now = DateTime.now();
      final lastSavedDate = DateTime.fromMillisecondsSinceEpoch(lastSaved);

      elapsed += now.difference(lastSavedDate);
      _startTimer(elapsed);
    }

    state = state.copyWith(
      isPunchedIn: isPunchedIn,
      elapsed: elapsed,
      punchInTime: punchInTime,
      firstPunchInTime: firstPunchInTime,
    );
  }

  /// ---------------- PUNCH IN ----------------
  Future<void> punchIn() async {
    if (state.isPunchedIn) return;

    final now = DateTime.now();

    final firstPunchStored = prefs.getInt('firstPunchInTime');

    if (firstPunchStored != null) {
      final stored = DateTime.fromMillisecondsSinceEpoch(firstPunchStored);

      /// ⭐ Reset if new day
      if (!_isSameDay(stored, now)) {
        await _resetForNewDay();
      }
    }

    prefs.setBool('isPunchedIn', true);
    prefs.setInt('punchInTime', now.millisecondsSinceEpoch);
    prefs.setInt('lastSavedTime', now.millisecondsSinceEpoch);

    /// Save first punch of the day
    if (prefs.getInt('firstPunchInTime') == null) {
      prefs.setInt('firstPunchInTime', now.millisecondsSinceEpoch);
    }

    _startTimer(Duration.zero);

    state = state.copyWith(
      isPunchedIn: true,
      punchInTime: now,
      firstPunchInTime: DateTime.fromMillisecondsSinceEpoch(
        prefs.getInt('firstPunchInTime')!,
      ),
    );
  }

  Future<void> _resetForNewDay() async {
    print("🆕 New day → resetting punch data");

    prefs.remove('punchInTime');
    prefs.remove('lastSavedTime');
    prefs.remove('firstPunchInTime');
    prefs.setInt('elapsed', 0);
    prefs.setBool('isPunchedIn', false);

    _timer?.cancel();

    state = PunchStatus(isPunchedIn: false, elapsed: Duration.zero);
  }

  /// ---------------- TIMER ----------------
  void _startTimer(Duration initialElapsed) {
    _timer?.cancel();

    state = state.copyWith(elapsed: initialElapsed);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final newElapsed = state.elapsed + const Duration(seconds: 1);

      state = state.copyWith(elapsed: newElapsed);

      prefs.setInt('elapsed', newElapsed.inSeconds);
      prefs.setInt('lastSavedTime', now.millisecondsSinceEpoch); // ⭐ IMPORTANT
    });
  }

  /// ---------------- PUNCH OUT ----------------
  Future<void> punchOut() async {
    if (!state.isPunchedIn) return;

    _timer?.cancel();

    prefs.setBool('isPunchedIn', false);
    prefs.setInt('elapsed', state.elapsed.inSeconds);
    prefs.remove('punchInTime');
    prefs.remove('lastSavedTime');

    state = state.copyWith(isPunchedIn: false);
  }

  bool _isSameDay(DateTime d1, DateTime d2) =>
      d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
