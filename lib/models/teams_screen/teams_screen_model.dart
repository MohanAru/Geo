import 'package:flutter_riverpod/flutter_riverpod.dart';

class TeamMember {
  final String name;
  final String role;
  final String employeeId;
  final bool isOnline;

  TeamMember({
    required this.name,
    required this.role,
    required this.employeeId,
    required this.isOnline,
  });
}

final teamProvider = Provider<List<TeamMember>>((ref) {
  return [
    TeamMember(
        name: "Javid Ahamed Z",
        role: "Accounts and admin Executive",
        employeeId: "SS116",
        isOnline: true),
    TeamMember(
        name: "Uma Freetha S",
        role: "Full Stack Developer",
        employeeId: "SS051",
        isOnline: true),
    TeamMember(
        name: "Archana S",
        role: "Full Stack Developer",
        employeeId: "SS075",
        isOnline: true),
    TeamMember(
        name: "Dinesh Kumar M",
        role: "SMM Strategist",
        employeeId: "SS077",
        isOnline: true),
  ];
});
