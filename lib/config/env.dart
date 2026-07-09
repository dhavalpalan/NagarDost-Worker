class Environment {
  // API Configuration
  static const String baseUrl = 'https://api.civicissuereporter.com/v1';
  // TODO: Replace with actual API endpoint when backend is ready
  // static const String baseUrl = 'https://your-backend-api.com/v1';

  // NagarDost API Configuration
  static const String nagarDostBaseUrl =
      'https://nagardost-api.sudeepmishra.com.np/api/v1';

  // AWS Configuration
  static const String awsRegion = 'us-east-1';
  static const String cognitoUserPoolId = 'us-east-1_xxxxxxxxx';
  static const String cognitoClientId = 'xxxxxxxxxxxxxxxxxxxxxxxxxx';
  static const String s3BucketName = 'civic-issue-media';

  // Map Configuration
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  static const String mapLibreApiKey = 'YOUR_MAPLIBRE_API_KEY';

  // Notification Configuration
  static const String fcmSenderId = '123456789';
  static const String fcmServerKey = 'YOUR_FCM_SERVER_KEY';

  // App Configuration
  static const String appName = 'Civic Issue Reporter';
  static const String appVersion = '1.0.0';
  static const int maxImageSize = 10 * 1024 * 1024; // 10MB
  static const int maxVideoSize = 50 * 1024 * 1024; // 50MB
  static const int maxVideoDuration = 60; // 60 seconds

  // Location Configuration
  static const double defaultLocationRadius = 100.0; // meters
  static const double publicLocationRadius = 500.0; // meters for public view

  // Rate Limiting
  static const int maxAnonymousReportsPerDay = 5;
  static const int maxReportsPerHour = 10;

  // Offline Configuration
  static const int maxOfflineQueueSize = 50;
  static const Duration syncInterval = Duration(minutes: 15);

  // Debug Configuration
  static const bool enableDebugLogs = true;
  static const bool enableAnalytics = false;
}
