// import 'dart:math';
// import '../models/issue_report.dart';

class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  // Mock user data
  static const List<Map<String, dynamic>> mockUsers = [
    {
      'id': 'user_001',
      'name': 'Rahul Sharma',
      'email': 'rahul.sharma@email.com',
      'phone': '+91-9876543210',
      'ward': 'Ward 15',
      'zone': 'Zone 3',
    },
    {
      'id': 'user_002',
      'name': 'Priya Patel',
      'email': 'priya.patel@email.com',
      'phone': '+91-8765432109',
      'ward': 'Ward 12',
      'zone': 'Zone 2',
    },
    {
      'id': 'user_003',
      'name': 'Amit Kumar',
      'email': 'amit.kumar@email.com',
      'phone': '+91-7654321098',
      'ward': 'Ward 8',
      'zone': 'Zone 1',
    },
  ];

  // Mock issue reports

  // Mock categories with icons and descriptions
  // static List<Map<String, dynamic>> getMockCategories() {
  //   return [
  //     {
  //       'category': IssueCategory.roadInfrastructure,
  //       'name': 'Road Infrastructure',
  //       'icon': '🛣️',
  //       'description': 'Potholes, broken roads, sidewalks, traffic signals',
  //       'color': 0xFF1976D2,
  //     },
  //     {
  //       'category': IssueCategory.waterSupply,
  //       'name': 'Water Supply',
  //       'icon': '💧',
  //       'description': 'Water shortage, pipe leaks, water quality issues',
  //       'color': 0xFF2196F3,
  //     },
  //     {
  //       'category': IssueCategory.electricity,
  //       'name': 'Electricity',
  //       'icon': '⚡',
  //       'description': 'Power outages, electrical hazards, transformer issues',
  //       'color': 0xFFFF9800,
  //     },
  //     {
  //       'category': IssueCategory.wasteManagement,
  //       'name': 'Waste Management',
  //       'icon': '🗑️',
  //       'description': 'Garbage collection, overflowing bins, street cleaning',
  //       'color': 0xFF795548,
  //     },
  //     {
  //       'category': IssueCategory.publicTransport,
  //       'name': 'Public Transport',
  //       'icon': '🚌',
  //       'description': 'Bus stops, metro stations, transport connectivity',
  //       'color': 0xFF4CAF50,
  //     },
  //     {
  //       'category': IssueCategory.streetLighting,
  //       'name': 'Street Lighting',
  //       'icon': '💡',
  //       'description': 'Non-working street lights, dark areas',
  //       'color': 0xFFFFEB3B,
  //     },
  //     {
  //       'category': IssueCategory.drainage,
  //       'name': 'Drainage',
  //       'icon': '🌊',
  //       'description': 'Clogged drains, waterlogging, sewage issues',
  //       'color': 0xFF607D8B,
  //     },
  //     {
  //       'category': IssueCategory.parksAndRecreation,
  //       'name': 'Parks & Recreation',
  //       'icon': '🌳',
  //       'description': 'Parks, playgrounds, recreational facilities',
  //       'color': 0xFF8BC34A,
  //     },
  //     {
  //       'category': IssueCategory.publicSafety,
  //       'name': 'Public Safety',
  //       'icon': '🛡️',
  //       'description': 'Crime, safety hazards, emergency situations',
  //       'color': 0xFFF44336,
  //     },
  //     {
  //       'category': IssueCategory.noisePollution,
  //       'name': 'Noise Pollution',
  //       'icon': '🔊',
  //       'description': 'Excessive noise, construction noise, traffic noise',
  //       'color': 0xFF9C27B0,
  //     },
  //     {
  //       'category': IssueCategory.airPollution,
  //       'name': 'Air Pollution',
  //       'icon': '🌫️',
  //       'description': 'Air quality, industrial emissions, vehicle pollution',
  //       'color': 0xFF795548,
  //     },
  //     {
  //       'category': IssueCategory.other,
  //       'name': 'Other',
  //       'icon': '📋',
  //       'description': 'Other civic issues not covered above',
  //       'color': 0xFF9E9E9E,
  //     },
  //   ];
  // }

  // // Mock wards and zones
  static List<Map<String, dynamic>> getMockWards() {
    return [
      {'id': 'ward_1', 'name': 'Ward 1', 'zone': 'Zone 1'},
      {'id': 'ward_2', 'name': 'Ward 2', 'zone': 'Zone 1'},
      {'id': 'ward_3', 'name': 'Ward 3', 'zone': 'Zone 1'},
      {'id': 'ward_4', 'name': 'Ward 4', 'zone': 'Zone 1'},
      {'id': 'ward_5', 'name': 'Ward 5', 'zone': 'Zone 1'},
      {'id': 'ward_6', 'name': 'Ward 6', 'zone': 'Zone 1'},
      {'id': 'ward_7', 'name': 'Ward 7', 'zone': 'Zone 1'},
      {'id': 'ward_8', 'name': 'Ward 8', 'zone': 'Zone 1'},
      {'id': 'ward_9', 'name': 'Ward 9', 'zone': 'Zone 2'},
      {'id': 'ward_10', 'name': 'Ward 10', 'zone': 'Zone 2'},
      {'id': 'ward_11', 'name': 'Ward 11', 'zone': 'Zone 2'},
      {'id': 'ward_12', 'name': 'Ward 12', 'zone': 'Zone 2'},
      {'id': 'ward_13', 'name': 'Ward 13', 'zone': 'Zone 2'},
      {'id': 'ward_14', 'name': 'Ward 14', 'zone': 'Zone 2'},
      {'id': 'ward_15', 'name': 'Ward 15', 'zone': 'Zone 3'},
      {'id': 'ward_16', 'name': 'Ward 16', 'zone': 'Zone 3'},
      {'id': 'ward_17', 'name': 'Ward 17', 'zone': 'Zone 3'},
      {'id': 'ward_18', 'name': 'Ward 18', 'zone': 'Zone 3'},
      {'id': 'ward_19', 'name': 'Ward 19', 'zone': 'Zone 3'},
      {'id': 'ward_20', 'name': 'Ward 20', 'zone': 'Zone 4'},
      {'id': 'ward_21', 'name': 'Ward 21', 'zone': 'Zone 4'},
      {'id': 'ward_22', 'name': 'Ward 22', 'zone': 'Zone 4'},
      {'id': 'ward_23', 'name': 'Ward 23', 'zone': 'Zone 4'},
      {'id': 'ward_24', 'name': 'Ward 24', 'zone': 'Zone 4'},
    ];
  }

  // Mock notifications
  static List<Map<String, dynamic>> getMockNotifications() {
    final now = DateTime.now();
    return [
      {
        'id': 'notif_001',
        'title': 'Issue Acknowledged',
        'body':
            'Your report "Pothole on Main Street" has been acknowledged by the Municipal Department.',
        'type': 'issue_update',
        'issueId': 'issue_001',
        'timestamp': now.subtract(const Duration(hours: 2)),
        'isRead': false,
      },
      {
        'id': 'notif_002',
        'title': 'Issue Resolved',
        'body':
            'Your report "Street Light Not Working" has been resolved. Please rate the resolution.',
        'type': 'issue_resolved',
        'issueId': 'issue_003',
        'timestamp': now.subtract(const Duration(days: 1)),
        'isRead': true,
      },
      {
        'id': 'notif_003',
        'title': 'New Comment',
        'body':
            'Municipal Department added a comment to your report "Water Supply Disruption".',
        'type': 'new_comment',
        'issueId': 'issue_002',
        'timestamp': now.subtract(const Duration(hours: 4)),
        'isRead': false,
      },
      {
        'id': 'notif_004',
        'title': 'Welcome to Civic Issue Reporter',
        'body':
            'Thank you for joining our community! Start reporting issues to make your city better.',
        'type': 'welcome',
        'issueId': null,
        'timestamp': now.subtract(const Duration(days: 7)),
        'isRead': true,
      },
    ];
  }

  // Mock statistics
  static Map<String, dynamic> getMockStatistics() {
    return {
      'totalReports': 1247,
      'resolvedReports': 892,
      'pendingReports': 355,
      'averageResolutionTime': '3.2 days',
      'userSatisfaction': 4.2,
      'topCategories': [
        {'category': 'Road Infrastructure', 'count': 234},
        {'category': 'Water Supply', 'count': 189},
        {'category': 'Waste Management', 'count': 156},
        {'category': 'Street Lighting', 'count': 123},
        {'category': 'Public Transport', 'count': 98},
      ],
      'monthlyTrends': [
        {'month': 'Jan', 'reports': 145, 'resolved': 132},
        {'month': 'Feb', 'reports': 167, 'resolved': 148},
        {'month': 'Mar', 'reports': 189, 'resolved': 165},
        {'month': 'Apr', 'reports': 156, 'resolved': 142},
        {'month': 'May', 'reports': 178, 'resolved': 156},
        {'month': 'Jun', 'reports': 145, 'resolved': 134},
      ],
    };
  }
}
