// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../config/theme.dart';
// import '../../services/connectivity_service.dart';
//
// class ConnectivityBanner extends StatelessWidget {
//   final ConnectivityService connectivityService;
//
//   const ConnectivityBanner({
//     super.key,
//     required this.connectivityService,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ConnectivityService>(
//       builder: (context, connectivity, child) {
//         if (connectivity.isConnected) {
//           return const SizedBox.shrink();
//         }
//
//         return Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(
//             horizontal: AppTheme.spacing16,
//             vertical: AppTheme.spacing8,
//           ),
//           decoration: BoxDecoration(
//             color: AppTheme.errorColor,
//             boxShadow: [
//               BoxShadow(
//                 color: AppTheme.errorColor.withOpacity(0.3),
//                 blurRadius: 4,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               const Icon(
//                 Icons.wifi_off_rounded,
//                 color: Colors.white,
//                 size: 20,
//               ),
//               const SizedBox(width: AppTheme.spacing8),
//               Expanded(
//                 child: Text(
//                   'No internet connection',
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                         color: Colors.white,
//                         fontWeight: FontWeight.w500,
//                       ),
//                 ),
//               ),
//               TextButton(
//                 onPressed: () async {
//                   await connectivity.checkConnectivity();
//                 },
//                 style: TextButton.styleFrom(
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppTheme.spacing12,
//                     vertical: AppTheme.spacing4,
//                   ),
//                 ),
//                 child: const Text(
//                   'Retry',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
