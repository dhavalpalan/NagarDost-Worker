import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';

/// A modular service for location-related operations including distance calculations
class LocationService {
  static const double _homeRadiusKm = 10.0; // 10km radius for home detection

  /// Calculate distance between two coordinates in kilometers
  static double calculateDistanceInKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2) / 1000;
  }

  /// Calculate distance between two coordinates in meters
  static double calculateDistanceInMeters(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  /// Check if current location is within home radius (10km)
  static bool isWithinHomeRadius(
    double currentLat,
    double currentLon,
    double homeLat,
    double homeLon,
  ) {
    final distance = calculateDistanceInKm(
      currentLat,
      currentLon,
      homeLat,
      homeLon,
    );
    return distance <= _homeRadiusKm;
  }

  /// Get location status (home or roaming) based on distance
  static LocationStatus getLocationStatus(
    double currentLat,
    double currentLon,
    double homeLat,
    double homeLon,
  ) {
    final isHome = isWithinHomeRadius(currentLat, currentLon, homeLat, homeLon);
    return isHome ? LocationStatus.home : LocationStatus.roaming;
  }

  /// Get distance from home with formatted string
  static String getDistanceFromHomeString(
    double currentLat,
    double currentLon,
    double homeLat,
    double homeLon,
  ) {
    final distance =
        calculateDistanceInKm(currentLat, currentLon, homeLat, homeLon);

    if (distance < 1) {
      return '${(distance * 1000).round()}m from home';
    } else {
      return '${distance.toStringAsFixed(1)}km from home';
    }
  }

  /// Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  /// Check location permission status
  static Future<LocationPermission> checkLocationPermission() async {
    return await Geolocator.checkPermission();
  }

  /// Request location permission
  static Future<LocationPermission> requestLocationPermission() async {
    return await Geolocator.requestPermission();
  }

  /// Get current position with high accuracy
  static Future<Position?> getCurrentPosition() async {
    try {
      // Check if location services are enabled
      final serviceEnabled = await isLocationServiceEnabled();

      if (!serviceEnabled) {
        if (kDebugMode) {
          print('Location services are disabled');
        }
        return null;
      }

      // Check permissions
      LocationPermission permission = await checkLocationPermission();

      if (permission == LocationPermission.denied) {
        permission = await requestLocationPermission();
        if (permission == LocationPermission.denied) {
          if (kDebugMode) {
            print('Location permissions are denied');
          }
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (kDebugMode) {
          print('Location permissions are permanently denied');
        }
        return null;
      }

      // Try to get current position with high accuracy first (shorter timeout)

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current position: $e');
      }
      return null;
    }
  }

  /// Validate if coordinates are valid
  static bool isValidCoordinates(double latitude, double longitude) {
    return latitude >= -90 &&
        latitude <= 90 &&
        longitude >= -180 &&
        longitude <= 180;
  }

  /// Get last known position as fallback
  static Future<Position?> getLastKnownPosition() async {
    try {
      return await Geolocator.getLastKnownPosition();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting last known position: $e');
      }
      return null;
    }
  }

  /// Get current position with fallback to last known position
  static Future<Position?> getCurrentPositionWithFallback() async {
    // Try to get current position first
    final currentPosition = await getCurrentPosition();
    if (currentPosition != null) {
      return currentPosition;
    }

    // If current position fails, try last known position
    if (kDebugMode) {
      print('Current position failed, trying last known position');
    }
    return await getLastKnownPosition();
  }

  /// Check if location permission is granted and services are enabled
  static Future<bool> isLocationReady() async {
    try {
      final isServiceEnabled = await isLocationServiceEnabled();
      final permission = await checkLocationPermission();

      return isServiceEnabled &&
          (permission == LocationPermission.whileInUse ||
              permission == LocationPermission.always);
    } catch (e) {
      if (kDebugMode) {
        print('Error checking location readiness: $e');
      }
      return false;
    }
  }

  /// Get location permission status for UI display
  static Future<LocationPermissionStatus> getLocationPermissionStatus() async {
    try {
      final isServiceEnabled = await isLocationServiceEnabled();

      if (!isServiceEnabled) {
        return LocationPermissionStatus.servicesDisabled;
      }

      final permission = await checkLocationPermission();

      switch (permission) {
        case LocationPermission.denied:
          return LocationPermissionStatus.denied;
        case LocationPermission.deniedForever:
          return LocationPermissionStatus.deniedForever;
        case LocationPermission.whileInUse:
        case LocationPermission.always:
          return LocationPermissionStatus.granted;
        case LocationPermission.unableToDetermine:
          return LocationPermissionStatus.unknown;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting location permission status: $e');
      }
      return LocationPermissionStatus.unknown;
    }
  }

  /// Get home radius constant
  static double get homeRadiusKm => _homeRadiusKm;
}

/// Enum for location status
enum LocationStatus {
  home,
  roaming,
}

/// Enum for location permission status
enum LocationPermissionStatus {
  granted,
  denied,
  deniedForever,
  servicesDisabled,
  unknown,
}

/// Extension for LocationStatus to get display properties
extension LocationStatusExtension on LocationStatus {
  String get displayName {
    switch (this) {
      case LocationStatus.home:
        return 'Home';
      case LocationStatus.roaming:
        return 'Roaming';
    }
  }

  String get description {
    switch (this) {
      case LocationStatus.home:
        return 'You are within 10km of your home location';
      case LocationStatus.roaming:
        return 'You are more than 10km from your home location';
    }
  }
}

/// Extension for LocationPermissionStatus to get display properties
extension LocationPermissionStatusExtension on LocationPermissionStatus {
  String get displayName {
    switch (this) {
      case LocationPermissionStatus.granted:
        return 'Location Access Granted';
      case LocationPermissionStatus.denied:
        return 'Location Access Denied';
      case LocationPermissionStatus.deniedForever:
        return 'Location Access Permanently Denied';
      case LocationPermissionStatus.servicesDisabled:
        return 'Location Services Disabled';
      case LocationPermissionStatus.unknown:
        return 'Location Status Unknown';
    }
  }

  String get description {
    switch (this) {
      case LocationPermissionStatus.granted:
        return 'Location services are enabled and permission is granted.';
      case LocationPermissionStatus.denied:
        return 'Location permission is denied. Please grant permission to use location features.';
      case LocationPermissionStatus.deniedForever:
        return 'Location permission is permanently denied. Please enable it in app settings.';
      case LocationPermissionStatus.servicesDisabled:
        return 'Location services are disabled. Please enable them in device settings.';
      case LocationPermissionStatus.unknown:
        return 'Unable to determine location permission status.';
    }
  }

  bool get isGranted => this == LocationPermissionStatus.granted;
  bool get needsPermission => this == LocationPermissionStatus.denied;
  bool get needsSettings =>
      this == LocationPermissionStatus.deniedForever ||
      this == LocationPermissionStatus.servicesDisabled;
}
