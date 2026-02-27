class HardCodedValues {
  static const Map<String, dynamic> admin = {
    "date": "2025-12-19",
    "user": {"userId": "SE101", "name": "Arun Kumar", "role": "ADMIN"},
    "attendance": {
      "isCheckedIn": true,
      "checkInTime": "09:05",
      "currentStatus": "ON_SITE",
    },
    "assignedSite": {
      "siteId": "SITE001",
      "siteName": "Prestige Lake View",
      "location": "Whitefield, Bengaluru",
      "geoFenceRadius": 150,
    },
    "movement": {
      "startedFrom": "Home",
      "directToSite": true,
      "reachedSiteAt": "09:32",
      "distanceTravelledKm": 14.6,
    },
    "summary": {
      "onSiteTime": "05h 40m",
      "travelTime": "01h 10m",
      "breakTime": "30m",
      "totalDistanceKm": 18.6,
    },
    "timeline": [
      {"type": "CHECK_IN", "time": "09:05", "location": "Home"},
      {
        "type": "TRAVEL",
        "from": "Home",
        "to": "Prestige Lake View",
        "startTime": "09:05",
        "endTime": "09:32",
        "distanceKm": 14.6,
      },
      {"type": "SITE_ENTRY", "siteId": "SITE001", "time": "09:32"},
      {"type": "BREAK", "startTime": "13:00", "endTime": "13:30"},
    ],
  };
  static const Map<String, dynamic> worker = {
    "date": "2025-12-19",
    "user": {
      "userId": "DP201",
      "name": "Ravi Kumar",
      "role": "DELIVERY_PERSON",
    },
    "attendance": {
      "isCheckedIn": true,
      "checkInTime": "08:45",
      "currentStatus": "IN_TRANSIT",
    },
    "summary": {
      "totalDeliveries": 8,
      "completedDeliveries": 5,
      "pendingDeliveries": 3,
      "workingTime": "06h 15m",
      "travelTime": "04h 20m",
      "totalDistanceKm": 42.8,
    },
    "currentTask": {
      "orderId": "ORD1023",
      "customerName": "Sundar Stores",
      "location": "KR Puram, Bengaluru",
    },
    "timeline": [
      {
        "type": "DELIVERY",
        "orderId": "ORD1018",
        "customer": "Ravi Traders",
        "checkIn": "09:20",
        "checkOut": "09:35",
        "status": "DELIVERED",
      },
      {
        "type": "DELIVERY",
        "orderId": "ORD1020",
        "customer": "Lakshmi Stores",
        "checkIn": "10:10",
        "checkOut": "10:25",
        "status": "DELIVERED",
      },
      {
        "type": "DELIVERY",
        "orderId": "ORD1023",
        "customer": "Sundar Stores",
        "checkIn": "11:40",
        "status": "IN_PROGRESS",
      },
    ],
  };

  static const Map<String, dynamic> manager = {
    "date": "2025-12-19",

    "user": {"userId": "TECH301", "name": "Mahesh", "role": "MANAGER"},

    "attendance": {
      "isCheckedIn": true,
      "checkInTime": "08:45",
      "currentStatus": "IN_TRANSIT",
    },

    "summary": {
      "jobs": {"assigned": 3, "completed": 2, "pending": 1},
      "time": {"workingMinutes": 320, "travelMinutes": 120, "idleMinutes": 40},
    },

    "currentTask": {
      "jobId": "JOB503",
      "customer": "Ramesh",
      "service": "AC Gas Refill",
      "location": "Whitefield",
      "status": "IN_PROGRESS",
      "startedAt": "13:05",
      "elapsedMinutes": 87,
    },

    "timeline": [
      {
        "type": "JOB",
        "jobId": "JOB501",
        "customer": "Anand",
        "service": "AC Installation",
        "checkIn": "09:45",
        "checkOut": "11:15",
        "status": "COMPLETED",
        "durationMinutes": 90,
      },
      {
        "type": "JOB",
        "jobId": "JOB502",
        "customer": "Meena",
        "service": "AC Service",
        "checkIn": "12:10",
        "checkOut": "13:00",
        "status": "COMPLETED",
        "durationMinutes": 50,
      },
      {
        "type": "JOB",
        "jobId": "JOB503",
        "customer": "Ramesh",
        "service": "AC Gas Refill",
        "checkIn": "13:05",
        "status": "IN_PROGRESS",
      },
    ],
  };
}
