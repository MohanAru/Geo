// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:geolocationpro/constants/asset_images.dart';
// import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
// import 'package:geolocationpro/utils/color/color_code.dart';

// // class PunchInButton extends StatefulHookConsumerWidget {
// //   final bool isPressed;
// //   final void Function(bool) onPressedChanged;
// //
// //   const PunchInButton({
// //     super.key,
// //     required this.isPressed,
// //     required this.onPressedChanged,
// //   });
// //
// //   @override
// //   ConsumerState<PunchInButton> createState() => _PunchInButtonState();
// // }
// //
// // class _PunchInButtonState extends ConsumerState<PunchInButton> {
// //   @override
// //   Widget build(BuildContext context) {
// //     final punchStatus = ref.watch(punchStatusProvider);
// //     final isPunchedIn = punchStatus.isPunchedIn;
// //
// //     return Center(
// //       child: GestureDetector(
// //         onTapDown: (_) => widget.onPressedChanged(true),
// //         onTapUp: (_) => widget.onPressedChanged(false),
// //         onTapCancel: () => widget.onPressedChanged(false),
// //         onTap: () {
// //           final notifier = ref.read(punchStatusProvider.notifier);
// //           isPunchedIn ? notifier.punchOut() : notifier.punchIn();
// //         },
// //         child: AnimatedScale(
// //           scale: widget.isPressed ? 0.95 : 1.0,
// //           duration: const Duration(milliseconds: 100),
// //           child: Container(
// //             width: 250,
// //             height: 250,
// //             decoration: const BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: Color(0xFFE2E6EA),
// //             ),
// //             alignment: Alignment.center,
// //             child: Container(
// //               width: 220,
// //               height: 220,
// //               decoration: const BoxDecoration(
// //                 shape: BoxShape.circle,
// //                 gradient: RadialGradient(
// //                   colors: [Color(0xFFFFFFFF), Color(0xFFF1F1F1)],
// //                   center: Alignment.center,
// //                   radius: 0.9,
// //                 ),
// //               ),
// //               child: Container(
// //                 margin: const EdgeInsets.all(12),
// //                 decoration: const BoxDecoration(
// //                   shape: BoxShape.circle,
// //                   color: Colors.white,
// //                 ),
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   children: [
// //                     SvgPicture.asset(
// //                       isPunchedIn
// //                           ? assetSvgImgs.punchOut
// //                           : assetSvgImgs.punchIn,
// //                       fit: BoxFit.contain,
// //                     ),
// //                     const SizedBox(height: 8),
// //                     Text(
// //                       isPunchedIn ? 'PUNCH OUT' : 'PUNCH IN',
// //                       style: const TextStyle(
// //                         color: Color(0xFF222F3E),
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: 16,
// //                         letterSpacing: 1.2,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }


// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:geolocationpro/constants/asset_images.dart';
// import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
// import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
// import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

// class PunchInButton extends StatefulHookConsumerWidget {
//   final bool isPressed;
//   final void Function(bool) onPressedChanged;

//   const PunchInButton({
//     super.key,
//     required this.isPressed,
//     required this.onPressedChanged,
//   });

//   @override
//   ConsumerState<PunchInButton> createState() => _PunchInButtonState();
// }

// class _PunchInButtonState extends ConsumerState<PunchInButton> {
//   @override
//   Widget build(BuildContext context) {
//     final punchStatus = ref.watch(punchStatusProvider);
//     final isPunchedIn = punchStatus.isPunchedIn;
//     final elapsed = punchStatus.elapsed;

//     // Max for 24 hours
//     final maxSeconds = 24 * 60 * 60;
//     final progress = (elapsed.inSeconds / maxSeconds).clamp(0.0, 1.0);

//     return Center(
//       child: GestureDetector(
//         onTapDown: (_) => widget.onPressedChanged(true),
//         onTapUp: (_) => widget.onPressedChanged(false),
//         onTapCancel: () => widget.onPressedChanged(false),
//         onTap: () {
//           final notifier = ref.read(punchStatusProvider.notifier);
//           isPunchedIn ? notifier.punchOut() : notifier.punchIn();
//         },
//         child: AnimatedScale(
//           scale: widget.isPressed ? 0.95 : 1.0,
//           duration: const Duration(milliseconds: 100),
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               SizedBox(
//                 width: screenUtils.width(context)*0.46,
//                 height: screenUtils.height(context)*0.26,
//                 // width: 260,
//                 // height: 260,
//                 child: CustomPaint(
//                   painter: RingPainter(progress),
//                 ),
//               ),

//               // Main punch button
//               Container(
//                 width: screenUtils.width(context)*0.45,
//                 height: screenUtils.height(context)*0.25,
//                 // width: 250,
//                 // height: 250,
//                 decoration: const BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Color(0xFFE2E6EA),
//                 ),
//                 alignment: Alignment.center,
//                 child: Container(
//                   width: screenUtils.width(context)*0.42,
//                   height: screenUtils.height(context)*0.22,
//                   // width: 220,
//                   // height: 220,
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                      // colors: [Palette.greyColor,Palette.redColor ],
//                       colors: [Color(0xFFFFFFFF), Color(0xFFF1F1F1)],
//                       center: Alignment.center,
//                       radius: 0.5,
//                     ),
//                   ),
//                   child: Container(
//                     margin: const EdgeInsets.all(12),
//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white,
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         SvgPicture.asset(
//                           isPunchedIn
//                               ? assetSvgImgs.punchOut
//                               : assetSvgImgs.punchIn,
//                           fit: BoxFit.contain,



//                         ),
//                     UIHelper.verticalSpaceSmall(),
//                         Text(
//                           isPunchedIn ? 'PUNCH OUT' : 'PUNCH IN',

//                           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                             color: Color(0xFF222F3E),
//                             fontWeight: FontWeight.bold,
//                             fontSize: 12,
//                             letterSpacing: 1.2,
//                           ),
//                           // style: const TextStyle(
//                           //   color: Color(0xFF222F3E),
//                           //   fontWeight: FontWeight.bold,
//                           //   fontSize: 16,
//                           //   letterSpacing: 1.2,
//                           // ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class RingPainter extends CustomPainter {
//   final double progress;

//   RingPainter(this.progress);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..color = Palette.yellowColor
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 6
//       ..strokeCap = StrokeCap.round;

//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = (size.width / 2) - 3;

//     final startAngle = -pi / 2; // Start from top
//     final sweepAngle = 2 * pi * progress;

//     canvas.drawArc(Rect.fromCircle(center: center, radius: radius),
//         startAngle, sweepAngle, false, paint);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }
