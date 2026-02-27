import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';

class Technician {
  final String date;
  final TechnicianUser user;
  final Attendance attendance;
  final TechnicianSummary summary;
  final TechnicianCurrentTask? currentTask;
  final List<TechnicianTimeline> timeline;

  Technician({
    required this.date,
    required this.user,
    required this.attendance,
    required this.summary,
    this.currentTask,
    required this.timeline,
  });

  factory Technician.fromJson(Map<String, dynamic> json) {
    return Technician(
      date: json['date'],
      user: TechnicianUser.fromJson(json['user']),
      attendance: Attendance.fromJson(json['attendance']),
      summary: TechnicianSummary.fromJson(json['summary']),
      currentTask: json['currentTask'] != null
          ? TechnicianCurrentTask.fromJson(json['currentTask'])
          : null,
      timeline: (json['timeline'] as List)
          .map((e) => TechnicianTimeline.fromJson(e))
          .toList(),
    );
  }
}

class TechnicianUser {
  final String userId;
  final String name;
  final String role;

  TechnicianUser({
    required this.userId,
    required this.name,
    required this.role,
  });

  factory TechnicianUser.fromJson(Map<String, dynamic> json) {
    return TechnicianUser(
      userId: json['userId'],
      name: json['name'],
      role: json['role'],
    );
  }
}

// class Attendance {
//   final bool isCheckedIn;
//   final String checkInTime;
//   final String currentStatus;

//   Attendance({
//     required this.isCheckedIn,
//     required this.checkInTime,
//     required this.currentStatus,
//   });

//   factory Attendance.fromJson(Map<String, dynamic> json) => Attendance(
//     isCheckedIn: json["isCheckedIn"],
//     checkInTime: json["checkInTime"],
//     currentStatus: json["currentStatus"],
//   );

//   Map<String, dynamic> toJson() => {
//     "isCheckedIn": isCheckedIn,
//     "checkInTime": checkInTime,
//     "currentStatus": currentStatus,
//   };
// }

class TechnicianTime {
  final int workingMinutes;
  final int travelMinutes;
  final int idleMinutes;

  TechnicianTime({
    required this.workingMinutes,
    required this.travelMinutes,
    required this.idleMinutes,
  });

  factory TechnicianTime.fromJson(Map<String, dynamic> json) {
    return TechnicianTime(
      workingMinutes: json['workingMinutes'],
      travelMinutes: json['travelMinutes'],
      idleMinutes: json['idleMinutes'],
    );
  }
}

class TechnicianSummary {
  final TechnicianJobs jobs;
  final TechnicianTime time;

  TechnicianSummary({required this.jobs, required this.time});

  factory TechnicianSummary.fromJson(Map<String, dynamic> json) {
    return TechnicianSummary(
      jobs: TechnicianJobs.fromJson(json['jobs']),
      time: TechnicianTime.fromJson(json['time']),
    );
  }
}

class TechnicianJobs {
  final int assigned;
  final int completed;
  final int pending;

  TechnicianJobs({
    required this.assigned,
    required this.completed,
    required this.pending,
  });

  factory TechnicianJobs.fromJson(Map<String, dynamic> json) {
    return TechnicianJobs(
      assigned: json['assigned'],
      completed: json['completed'],
      pending: json['pending'],
    );
  }
}

class TechnicianCurrentTask {
  final String jobId;
  final String customer;
  final String service;
  final String location;
  final String status;
  final String startedAt;
  final int elapsedMinutes;

  TechnicianCurrentTask({
    required this.jobId,
    required this.customer,
    required this.service,
    required this.location,
    required this.status,
    required this.startedAt,
    required this.elapsedMinutes,
  });

  factory TechnicianCurrentTask.fromJson(Map<String, dynamic> json) {
    return TechnicianCurrentTask(
      jobId: json['jobId'],
      customer: json['customer'],
      service: json['service'],
      location: json['location'],
      status: json['status'],
      startedAt: json['startedAt'],
      elapsedMinutes: json['elapsedMinutes'],
    );
  }
}

class TechnicianTimeline {
  final String type;
  final String jobId;
  final String customer;
  final String service;
  final String checkIn;
  final String? checkOut;
  final String status;
  final int? durationMinutes;

  TechnicianTimeline({
    required this.type,
    required this.jobId,
    required this.customer,
    required this.service,
    required this.checkIn,
    this.checkOut,
    required this.status,
    this.durationMinutes,
  });

  factory TechnicianTimeline.fromJson(Map<String, dynamic> json) {
    return TechnicianTimeline(
      type: json['type'],
      jobId: json['jobId'],
      customer: json['customer'],
      service: json['service'],
      checkIn: json['checkIn'],
      checkOut: json['checkOut'],
      status: json['status'],
      durationMinutes: json['durationMinutes'],
    );
  }
}
