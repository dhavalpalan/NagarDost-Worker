// import 'dart:async';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/foundation.dart';
//
// class ConnectivityService extends ChangeNotifier {
//   final Connectivity _connectivity = Connectivity();
//   StreamSubscription<ConnectivityResult>? _connectivitySubscription;
//
//   ConnectivityResult _connectivityResult = ConnectivityResult.none;
//   bool _isConnected = false;
//
//   ConnectivityResult get connectivityResult => _connectivityResult;
//   bool get isConnected => _isConnected;
//
//   ConnectivityService() {
//     _initConnectivity();
//     _setupConnectivityStream();
//   }
//
//   Future<void> _initConnectivity() async {
//     try {
//       final result = await _connectivity.checkConnectivity();
//       _updateConnectivityStatus(result);
//     } catch (e) {
//       if (kDebugMode) {
//         print('Error checking connectivity: $e');
//       }
//       _updateConnectivityStatus(ConnectivityResult.none);
//     }
//   }
//
//   void _setupConnectivityStream() {
//     _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
//       (ConnectivityResult result) {
//         _updateConnectivityStatus(result);
//       },
//       onError: (error) {
//         if (kDebugMode) {
//           print('Connectivity stream error: $error');
//         }
//         _updateConnectivityStatus(ConnectivityResult.none);
//       },
//     );
//   }
//
//   void _updateConnectivityStatus(ConnectivityResult result) {
//     _connectivityResult = result;
//     _isConnected = result != ConnectivityResult.none;
//     notifyListeners();
//   }
//
//   Future<bool> checkConnectivity() async {
//     try {
//       final result = await _connectivity.checkConnectivity();
//       _updateConnectivityStatus(result);
//       return _isConnected;
//     } catch (e) {
//       if (kDebugMode) {
//         print('Error checking connectivity: $e');
//       }
//       _updateConnectivityStatus(ConnectivityResult.none);
//       return false;
//     }
//   }
//
//   @override
//   void dispose() {
//     _connectivitySubscription?.cancel();
//     super.dispose();
//   }
// }
