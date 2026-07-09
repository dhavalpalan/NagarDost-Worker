// import 'package:flutter/material.dart';
// import '../services/location_service.dart';
// import '../config/theme.dart';
//
// /// A reusable widget that displays location status (Home/Roaming) with appropriate styling
// class LocationBadge extends StatelessWidget {
//   final LocationStatus status;
//   final String? distanceText;
//   final bool showDistance;
//   final double? size;
//   final VoidCallback? onTap;
//
//   const LocationBadge({
//     super.key,
//     required this.status,
//     this.distanceText,
//     this.showDistance = true,
//     this.size,
//     this.onTap,
//   });
//
//   /// Factory constructor to create badge from coordinates
//   factory LocationBadge.fromCoordinates({
//     required double currentLat,
//     required double currentLon,
//     required double homeLat,
//     required double homeLon,
//     bool showDistance = true,
//     double? size,
//     VoidCallback? onTap,
//   }) {
//     final status = LocationService.getLocationStatus(
//       currentLat,
//       currentLon,
//       homeLat,
//       homeLon,
//     );
//
//     final distanceText = showDistance
//         ? LocationService.getDistanceFromHomeString(
//             currentLat,
//             currentLon,
//             homeLat,
//             homeLon,
//           )
//         : null;
//
//     return LocationBadge(
//       status: status,
//       distanceText: distanceText,
//       showDistance: showDistance,
//       size: size,
//       onTap: onTap,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final badgeSize = size ?? 24.0;
//     final isHome = status == LocationStatus.home;
//
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: badgeSize * 0.4,
//           vertical: badgeSize * 0.2,
//         ),
//         decoration: BoxDecoration(
//           color: isHome
//               ? AppTheme.successColor.withOpacity(0.1)
//               : AppTheme.warningColor.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(badgeSize * 0.5),
//           border: Border.all(
//             color: isHome
//                 ? AppTheme.successColor.withOpacity(0.3)
//                 : AppTheme.warningColor.withOpacity(0.3),
//             width: 1,
//           ),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isHome ? Icons.home : Icons.explore,
//               size: badgeSize * 0.7,
//               color: isHome ? AppTheme.successColor : AppTheme.warningColor,
//             ),
//             if (showDistance && distanceText != null) ...[
//               SizedBox(width: badgeSize * 0.2),
//               Flexible(
//                 child: Text(
//                   distanceText!,
//                   style: TextStyle(
//                     fontSize: badgeSize * 0.4,
//                     fontWeight: FontWeight.w500,
//                     color:
//                         isHome ? AppTheme.successColor : AppTheme.warningColor,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// A compact version of the location badge for use in app bars or tight spaces
// class CompactLocationBadge extends StatelessWidget {
//   final LocationStatus status;
//   final double? size;
//   final VoidCallback? onTap;
//
//   const CompactLocationBadge({
//     super.key,
//     required this.status,
//     this.size,
//     this.onTap,
//   });
//
//   /// Factory constructor to create compact badge from coordinates
//   factory CompactLocationBadge.fromCoordinates({
//     required double currentLat,
//     required double currentLon,
//     required double homeLat,
//     required double homeLon,
//     double? size,
//     VoidCallback? onTap,
//   }) {
//     final status = LocationService.getLocationStatus(
//       currentLat,
//       currentLon,
//       homeLat,
//       homeLon,
//     );
//
//     return CompactLocationBadge(
//       status: status,
//       size: size,
//       onTap: onTap,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final badgeSize = size ?? 20.0;
//     final isHome = status == LocationStatus.home;
//
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: badgeSize,
//         height: badgeSize,
//         decoration: BoxDecoration(
//           color: isHome
//               ? AppTheme.successColor.withOpacity(0.1)
//               : AppTheme.warningColor.withOpacity(0.1),
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: isHome
//                 ? AppTheme.successColor.withOpacity(0.3)
//                 : AppTheme.warningColor.withOpacity(0.3),
//             width: 1,
//           ),
//         ),
//         child: Icon(
//           isHome ? Icons.home : Icons.explore,
//           size: badgeSize * 0.6,
//           color: isHome ? AppTheme.successColor : AppTheme.warningColor,
//         ),
//       ),
//     );
//   }
// }
//
// /// A detailed location status card for profile screens
// class LocationStatusCard extends StatelessWidget {
//   final LocationStatus status;
//   final String? distanceText;
//   final String? currentAddress;
//   final VoidCallback? onTap;
//
//   const LocationStatusCard({
//     super.key,
//     required this.status,
//     this.distanceText,
//     this.currentAddress,
//     this.onTap,
//   });
//
//   /// Factory constructor to create status card from coordinates
//   factory LocationStatusCard.fromCoordinates({
//     required double currentLat,
//     required double currentLon,
//     required double homeLat,
//     required double homeLon,
//     String? currentAddress,
//     VoidCallback? onTap,
//   }) {
//     final status = LocationService.getLocationStatus(
//       currentLat,
//       currentLon,
//       homeLat,
//       homeLon,
//     );
//
//     final distanceText = LocationService.getDistanceFromHomeString(
//       currentLat,
//       currentLon,
//       homeLat,
//       homeLon,
//     );
//
//     return LocationStatusCard(
//       status: status,
//       distanceText: distanceText,
//       currentAddress: currentAddress,
//       onTap: onTap,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isHome = status == LocationStatus.home;
//
//     return Card(
//       margin: const EdgeInsets.only(bottom: AppTheme.spacing8),
//       child: ListTile(
//         contentPadding: const EdgeInsets.all(AppTheme.spacing16),
//         leading: CircleAvatar(
//           backgroundColor: isHome
//               ? AppTheme.successColor.withOpacity(0.1)
//               : AppTheme.warningColor.withOpacity(0.1),
//           child: Icon(
//             isHome ? Icons.home : Icons.explore,
//             color: isHome ? AppTheme.successColor : AppTheme.warningColor,
//           ),
//         ),
//         title: Text(
//           status.displayName,
//           style: TextStyle(
//             fontWeight: FontWeight.w600,
//             color: isHome ? AppTheme.successColor : AppTheme.warningColor,
//           ),
//         ),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (distanceText != null)
//               Text(
//                 distanceText!,
//                 style: TextStyle(
//                   color: Theme.of(context)
//                       .colorScheme
//                       .onBackground
//                       .withOpacity(0.7),
//                 ),
//               ),
//             if (currentAddress != null)
//               Text(
//                 currentAddress!,
//                 style: TextStyle(
//                   color: Theme.of(context)
//                       .colorScheme
//                       .onBackground
//                       .withOpacity(0.5),
//                   fontSize: 12,
//                 ),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//           ],
//         ),
//         trailing: const Icon(Icons.chevron_right),
//         onTap: onTap,
//       ),
//     );
//   }
// }
