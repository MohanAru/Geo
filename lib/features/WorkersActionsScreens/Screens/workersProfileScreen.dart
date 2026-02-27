import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Models/workersProfileModel.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

@RoutePage()
class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final dummy = UserProfileModel(
      name: "Raj Kumar",
      employeeCode: "EMP102",
      role: "WORKER",
      mobile: "9876543210",
      email: "raj@gmail.com",
      status: "ACTIVE",
      organizationName: "Seyasoftech Pvt Ltd",
      defaultSite: "Chennai Site",
      assignedSites: ["Chennai Site", "Bangalore Site"],
      managerName: "Suresh",
      managerMobile: "9123456780",
      managerEmail: "suresh@gmail.com",
    );

    return Scaffold(
      backgroundColor: Palette.whiteColor,
      appBar: AppBar(
        backgroundColor: Palette.whiteColor,
        scrolledUnderElevation: 0,
        title: Text("My Profile", style: AppTheme.headingStyle(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ProfileCard(dummy),
          OrganizationCard(dummy),
          SiteCard(dummy),
          ManagerCard(dummy),
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final UserProfileModel data;

  const ProfileCard(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      title: "Profile",
      child: Column(
        children: [
          _InfoRow("Name", data.name),
          _InfoRow("Employee Code", data.employeeCode),
          _InfoRow("Role", data.role),
          _InfoRow("Mobile", data.mobile),
          _InfoRow("Email", data.email),
          _InfoRow("Status", data.status),
        ],
      ),
    );
  }
}

class OrganizationCard extends StatelessWidget {
  final UserProfileModel data;

  const OrganizationCard(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      title: "Organization",
      child: Column(children: [_InfoRow("Company", data.organizationName)]),
    );
  }
}

class SiteCard extends StatelessWidget {
  final UserProfileModel data;

  const SiteCard(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      title: "Assigned Sites",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoRow("Default Site", data.defaultSite),
          const SizedBox(height: 8),
          Text("Other Sites", style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          ...data.assignedSites.map(
            (site) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text("• $site"),
            ),
          ),
        ],
      ),
    );
  }
}

class ManagerCard extends StatelessWidget {
  final UserProfileModel data;

  const ManagerCard(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    return _CardContainer(
      title: "Reporting Manager",
      child: Column(
        children: [
          _InfoRow("Name", data.managerName),
          _InfoRow("Mobile", data.managerMobile),
          _InfoRow("Email", data.managerEmail),
        ],
      ),
    );
  }
}

class _CardContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const _CardContainer({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Palette.primary.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            blurRadius: 2,
            offset: Offset(0, 1),
            color: Palette.primary.withOpacity(0.1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.bodyTitle(context)),
          const Divider(),
          child,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: AppTheme.bodycontentStyle(
                context,
              ).copyWith(color: Theme.of(context).hintColor),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(value, style: AppTheme.bodycontentStyle(context)),
          ),
        ],
      ),
    );
  }
}
