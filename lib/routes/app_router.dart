import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:geolocationpro/features/AdminActionScreens/AdminAttendanceScreens/attendanceApprAdmin.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/location_type_screen.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/forgot_password_screen.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/forgot_pasword_screen_new_password.dart';
import 'package:geolocationpro/features/Authentication/login/login_screen.dart';
import 'package:geolocationpro/features/Dashboard/dashBoardMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/adminMainScreen.dart';
import 'package:geolocationpro/features/ManagerActionScreens/ManagerAttendanceAppScreens/managerAttendanceAppMainscreen.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Screens/workersAttHisMainScreen.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Screens/workersProfileScreen.dart';

import 'package:geolocationpro/features/announcement_screen/announcement_screen.dart';
import 'package:geolocationpro/features/aproval_screen/approval_screen.dart';
import 'package:geolocationpro/features/attendence_screen/attendence_screen.dart';
import 'package:geolocationpro/features/birthday_screen/birthday_screen.dart';
import 'package:geolocationpro/features/holidays_screen/holidays_screen.dart';
import 'package:geolocationpro/features/home_screen/user_home_screen.dart';
import 'package:geolocationpro/features/hr_letter_screen/hr_letter_screen.dart';
import 'package:geolocationpro/features/leave_tracker_screen/leave_tracker_add_screen.dart';
import 'package:geolocationpro/features/leave_tracker_screen/leave_tracker_screen.dart';
import 'package:geolocationpro/features/onboarding_screens/onboarding_screens.dart';
import 'package:geolocationpro/features/permission_screen/apply_on_duty_screen.dart';
import 'package:geolocationpro/features/permission_screen/apply_permission_screen.dart';
import 'package:geolocationpro/features/permission_screen/permission_screen.dart';
import 'package:geolocationpro/features/projects_screen/projects_screen.dart';
import 'package:geolocationpro/features/reimburesement_request_screen/reimburesement_request_screen.dart';
import 'package:geolocationpro/features/salary_advance_screen/add_salary_advance_screen.dart';
import 'package:geolocationpro/features/salary_advance_screen/salary_advance_screen.dart';
import 'package:geolocationpro/features/services_screen/service_body.dart';
import 'package:geolocationpro/features/splash_screen/splash_screen.dart';
import 'package:geolocationpro/features/teams_screen/teams_screen.dart';
import 'package:geolocationpro/features/tickets_screen/grid_view_tickets.dart';
import 'package:geolocationpro/features/tickets_screen/tickets_screen.dart';
import 'package:geolocationpro/features/tickets_screen/view_tickets_screen.dart';
import 'package:geolocationpro/features/time_tracker_screen/time_sheet_filter_screen.dart';
import 'package:geolocationpro/features/time_tracker_screen/time_tracker_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    /// ---------------- AUTH FLOW ----------------
    AutoRoute(page: SplashRoute.page),
    AutoRoute(page: OnboardingRoutes.page),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: ForgotPasswordRoute.page),
    AutoRoute(page: ForgotPaswordRouteNewPassword.page),

    /// ---------------- DASHBOARD ----------------
    AutoRoute(page: DashBoardRoute.page, initial: true),
    AutoRoute(page: UserHomeRoute.page),
    // AutoRoute(page: AdminMainRoute.page),

    /// ---------------- ATTENDANCE ----------------
    AutoRoute(page: AttendanceRoute.page),
    AutoRoute(page: AttendanceHistoryRoute.page),
    AutoRoute(page: ManagerAttendanceApprovalRoute.page),
    AutoRoute(page: WorkerAttendanceApprovalRoute.page),
    AutoRoute(page: ApprovalRoute.page),

    /// ---------------- SITE / LOCATION ----------------
    AutoRoute(page: LocationTypeRoute.page),

    /// ---------------- HR MODULES ----------------
    AutoRoute(page: LeaveTrackerRoute.page),
    AutoRoute(page: LeaveTrackerAddRoute.page),
    AutoRoute(page: SalaryAdvanceRoute.page),
    AutoRoute(page: AddSalaryAdvanceRoute.page),
    AutoRoute(page: HrLetterRoute.page),
    AutoRoute(page: HolidaysRoute.page),
    AutoRoute(page: BirthdayRoute.page),
    AutoRoute(page: AnnouncementRoute.page),
    AutoRoute(page: ProjectsRoute.page),
    AutoRoute(page: TeamRoute.page),
    AutoRoute(page: PermissionRoute.page),
    AutoRoute(page: ApplyPermissionRoute.page),
    AutoRoute(page: ApplyOnDutyRoute.page),
    AutoRoute(page: ServiceBodyRoute.page),

    /// ---------------- TICKETS ----------------
    AutoRoute(page: TicketsRoute.page),
    AutoRoute(page: ViewTicketsRoute.page),
    AutoRoute(page: GridViewTicketRoute.page),

    /// ---------------- TIME TRACKER ----------------
    AutoRoute(page: TimeTrackerRoute.page),
    AutoRoute(page: TimeSheetFilterRoute.page),

    /// ---------------- PROFILE ----------------
    AutoRoute(page: MyProfileRoute.page),
  ];
}
