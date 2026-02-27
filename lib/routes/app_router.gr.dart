// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AddSalaryAdvanceScreen]
class AddSalaryAdvanceRoute extends PageRouteInfo<void> {
  const AddSalaryAdvanceRoute({List<PageRouteInfo>? children})
    : super(AddSalaryAdvanceRoute.name, initialChildren: children);

  static const String name = 'AddSalaryAdvanceRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddSalaryAdvanceScreen();
    },
  );
}

/// generated route for
/// [AnnouncementScreen]
class AnnouncementRoute extends PageRouteInfo<void> {
  const AnnouncementRoute({List<PageRouteInfo>? children})
    : super(AnnouncementRoute.name, initialChildren: children);

  static const String name = 'AnnouncementRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AnnouncementScreen();
    },
  );
}

/// generated route for
/// [ApplyOnDutyScreen]
class ApplyOnDutyRoute extends PageRouteInfo<void> {
  const ApplyOnDutyRoute({List<PageRouteInfo>? children})
    : super(ApplyOnDutyRoute.name, initialChildren: children);

  static const String name = 'ApplyOnDutyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ApplyOnDutyScreen();
    },
  );
}

/// generated route for
/// [ApplyPermissionScreen]
class ApplyPermissionRoute extends PageRouteInfo<void> {
  const ApplyPermissionRoute({List<PageRouteInfo>? children})
    : super(ApplyPermissionRoute.name, initialChildren: children);

  static const String name = 'ApplyPermissionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ApplyPermissionScreen();
    },
  );
}

/// generated route for
/// [ApprovalScreen]
class ApprovalRoute extends PageRouteInfo<void> {
  const ApprovalRoute({List<PageRouteInfo>? children})
    : super(ApprovalRoute.name, initialChildren: children);

  static const String name = 'ApprovalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ApprovalScreen();
    },
  );
}

/// generated route for
/// [AttendanceHistoryScreen]
class AttendanceHistoryRoute extends PageRouteInfo<void> {
  const AttendanceHistoryRoute({List<PageRouteInfo>? children})
    : super(AttendanceHistoryRoute.name, initialChildren: children);

  static const String name = 'AttendanceHistoryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AttendanceHistoryScreen();
    },
  );
}

/// generated route for
/// [AttendanceScreen]
class AttendanceRoute extends PageRouteInfo<void> {
  const AttendanceRoute({List<PageRouteInfo>? children})
    : super(AttendanceRoute.name, initialChildren: children);

  static const String name = 'AttendanceRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AttendanceScreen();
    },
  );
}

/// generated route for
/// [BirthdayScreen]
class BirthdayRoute extends PageRouteInfo<void> {
  const BirthdayRoute({List<PageRouteInfo>? children})
    : super(BirthdayRoute.name, initialChildren: children);

  static const String name = 'BirthdayRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BirthdayScreen();
    },
  );
}

/// generated route for
/// [DashBoardScreen]
class DashBoardRoute extends PageRouteInfo<void> {
  const DashBoardRoute({List<PageRouteInfo>? children})
    : super(DashBoardRoute.name, initialChildren: children);

  static const String name = 'DashBoardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashBoardScreen();
    },
  );
}

/// generated route for
/// [ForgotPasswordScreen]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [ForgotPaswordScreenNewPassword]
class ForgotPaswordRouteNewPassword extends PageRouteInfo<void> {
  const ForgotPaswordRouteNewPassword({List<PageRouteInfo>? children})
    : super(ForgotPaswordRouteNewPassword.name, initialChildren: children);

  static const String name = 'ForgotPaswordRouteNewPassword';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPaswordScreenNewPassword();
    },
  );
}

/// generated route for
/// [GridViewTicketScreen]
class GridViewTicketRoute extends PageRouteInfo<GridViewTicketRouteArgs> {
  GridViewTicketRoute({
    Key? key,
    required String ticketName,
    required List<Map<String, String>> tickets,
    List<PageRouteInfo>? children,
  }) : super(
         GridViewTicketRoute.name,
         args: GridViewTicketRouteArgs(
           key: key,
           ticketName: ticketName,
           tickets: tickets,
         ),
         initialChildren: children,
       );

  static const String name = 'GridViewTicketRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GridViewTicketRouteArgs>();
      return GridViewTicketScreen(
        key: args.key,
        ticketName: args.ticketName,
        tickets: args.tickets,
      );
    },
  );
}

class GridViewTicketRouteArgs {
  const GridViewTicketRouteArgs({
    this.key,
    required this.ticketName,
    required this.tickets,
  });

  final Key? key;

  final String ticketName;

  final List<Map<String, String>> tickets;

  @override
  String toString() {
    return 'GridViewTicketRouteArgs{key: $key, ticketName: $ticketName, tickets: $tickets}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GridViewTicketRouteArgs) return false;
    return key == other.key &&
        ticketName == other.ticketName &&
        const ListEquality<Map<String, String>>().equals(
          tickets,
          other.tickets,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      ticketName.hashCode ^
      const ListEquality<Map<String, String>>().hash(tickets);
}

/// generated route for
/// [HolidaysScreen]
class HolidaysRoute extends PageRouteInfo<void> {
  const HolidaysRoute({List<PageRouteInfo>? children})
    : super(HolidaysRoute.name, initialChildren: children);

  static const String name = 'HolidaysRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HolidaysScreen();
    },
  );
}

/// generated route for
/// [HrLetterScreen]
class HrLetterRoute extends PageRouteInfo<void> {
  const HrLetterRoute({List<PageRouteInfo>? children})
    : super(HrLetterRoute.name, initialChildren: children);

  static const String name = 'HrLetterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HrLetterScreen();
    },
  );
}

/// generated route for
/// [LeaveTrackerAddScreen]
class LeaveTrackerAddRoute extends PageRouteInfo<void> {
  const LeaveTrackerAddRoute({List<PageRouteInfo>? children})
    : super(LeaveTrackerAddRoute.name, initialChildren: children);

  static const String name = 'LeaveTrackerAddRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LeaveTrackerAddScreen();
    },
  );
}

/// generated route for
/// [LeaveTrackerScreen]
class LeaveTrackerRoute extends PageRouteInfo<void> {
  const LeaveTrackerRoute({List<PageRouteInfo>? children})
    : super(LeaveTrackerRoute.name, initialChildren: children);

  static const String name = 'LeaveTrackerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LeaveTrackerScreen();
    },
  );
}

/// generated route for
/// [LocationTypeScreen]
class LocationTypeRoute extends PageRouteInfo<void> {
  const LocationTypeRoute({List<PageRouteInfo>? children})
    : super(LocationTypeRoute.name, initialChildren: children);

  static const String name = 'LocationTypeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LocationTypeScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [ManagerAttendanceApprovalScreen]
class ManagerAttendanceApprovalRoute extends PageRouteInfo<void> {
  const ManagerAttendanceApprovalRoute({List<PageRouteInfo>? children})
    : super(ManagerAttendanceApprovalRoute.name, initialChildren: children);

  static const String name = 'ManagerAttendanceApprovalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ManagerAttendanceApprovalScreen();
    },
  );
}

/// generated route for
/// [MyProfileScreen]
class MyProfileRoute extends PageRouteInfo<void> {
  const MyProfileRoute({List<PageRouteInfo>? children})
    : super(MyProfileRoute.name, initialChildren: children);

  static const String name = 'MyProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyProfileScreen();
    },
  );
}

/// generated route for
/// [OnboardingScreens]
class OnboardingRoutes extends PageRouteInfo<void> {
  const OnboardingRoutes({List<PageRouteInfo>? children})
    : super(OnboardingRoutes.name, initialChildren: children);

  static const String name = 'OnboardingRoutes';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingScreens();
    },
  );
}

/// generated route for
/// [PermissionScreen]
class PermissionRoute extends PageRouteInfo<void> {
  const PermissionRoute({List<PageRouteInfo>? children})
    : super(PermissionRoute.name, initialChildren: children);

  static const String name = 'PermissionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PermissionScreen();
    },
  );
}

/// generated route for
/// [ProjectsScreen]
class ProjectsRoute extends PageRouteInfo<void> {
  const ProjectsRoute({List<PageRouteInfo>? children})
    : super(ProjectsRoute.name, initialChildren: children);

  static const String name = 'ProjectsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProjectsScreen();
    },
  );
}

/// generated route for
/// [ReimburesementRequestScreen]
class ReimburesementRequestRoute extends PageRouteInfo<void> {
  const ReimburesementRequestRoute({List<PageRouteInfo>? children})
    : super(ReimburesementRequestRoute.name, initialChildren: children);

  static const String name = 'ReimburesementRequestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ReimburesementRequestScreen();
    },
  );
}

/// generated route for
/// [SalaryAdvanceScreen]
class SalaryAdvanceRoute extends PageRouteInfo<void> {
  const SalaryAdvanceRoute({List<PageRouteInfo>? children})
    : super(SalaryAdvanceRoute.name, initialChildren: children);

  static const String name = 'SalaryAdvanceRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SalaryAdvanceScreen();
    },
  );
}

/// generated route for
/// [ServiceBodyScreen]
class ServiceBodyRoute extends PageRouteInfo<void> {
  const ServiceBodyRoute({List<PageRouteInfo>? children})
    : super(ServiceBodyRoute.name, initialChildren: children);

  static const String name = 'ServiceBodyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ServiceBodyScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [TeamScreen]
class TeamRoute extends PageRouteInfo<void> {
  const TeamRoute({List<PageRouteInfo>? children})
    : super(TeamRoute.name, initialChildren: children);

  static const String name = 'TeamRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TeamScreen();
    },
  );
}

/// generated route for
/// [TicketsScreen]
class TicketsRoute extends PageRouteInfo<void> {
  const TicketsRoute({List<PageRouteInfo>? children})
    : super(TicketsRoute.name, initialChildren: children);

  static const String name = 'TicketsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TicketsScreen();
    },
  );
}

/// generated route for
/// [TimeSheetFilterScreen]
class TimeSheetFilterRoute extends PageRouteInfo<void> {
  const TimeSheetFilterRoute({List<PageRouteInfo>? children})
    : super(TimeSheetFilterRoute.name, initialChildren: children);

  static const String name = 'TimeSheetFilterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TimeSheetFilterScreen();
    },
  );
}

/// generated route for
/// [TimeTrackerScreen]
class TimeTrackerRoute extends PageRouteInfo<void> {
  const TimeTrackerRoute({List<PageRouteInfo>? children})
    : super(TimeTrackerRoute.name, initialChildren: children);

  static const String name = 'TimeTrackerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TimeTrackerScreen();
    },
  );
}

/// generated route for
/// [UserHomeScreen]
class UserHomeRoute extends PageRouteInfo<void> {
  const UserHomeRoute({List<PageRouteInfo>? children})
    : super(UserHomeRoute.name, initialChildren: children);

  static const String name = 'UserHomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const UserHomeScreen();
    },
  );
}

/// generated route for
/// [ViewTicketsScreen]
class ViewTicketsRoute extends PageRouteInfo<void> {
  const ViewTicketsRoute({List<PageRouteInfo>? children})
    : super(ViewTicketsRoute.name, initialChildren: children);

  static const String name = 'ViewTicketsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ViewTicketsScreen();
    },
  );
}

/// generated route for
/// [WorkerAttendanceApprovalScreen]
class WorkerAttendanceApprovalRoute extends PageRouteInfo<void> {
  const WorkerAttendanceApprovalRoute({List<PageRouteInfo>? children})
    : super(WorkerAttendanceApprovalRoute.name, initialChildren: children);

  static const String name = 'WorkerAttendanceApprovalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WorkerAttendanceApprovalScreen();
    },
  );
}
