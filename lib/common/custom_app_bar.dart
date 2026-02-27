import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final bool showBackButton;
//   final String? title;
//   final VoidCallback? onBack;
//
//   const CustomAppBar({
//     Key? key,
//     this.showBackButton = false,
//     this.title,
//     this.onBack,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Column(
//         children: [
//           Container(
//              height: 60,
//
//             padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 12),
//             decoration: const BoxDecoration(
//               color: Colors.transparent,
//             ),
//             child: Row(
//               children: [
//                 if (showBackButton)
//                   GestureDetector(
//                     onTap: onBack ?? () => Navigator.pop(context),
//                     child: Container(
//                       padding: const EdgeInsets.all(6),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(color:Palette.blackColor),
//                       ),
//                       child: const Icon(Icons.arrow_back, size: 18, color:Palette.blackColor),
//                     ),
//                   ),
//                 if (title != null)
//                   Padding(
//                     padding: const EdgeInsets.only(left: 12),
//                     child: Text(
//                       title!,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final IconData? rightIcon;
  final VoidCallback? onRightIconPressed;
  final IconData? leftIcon;
  final VoidCallback? onLeftIconPressed;
  final String? title;
  final double height;
  final TextStyle? textStyle;
  final Color? drawerIconColor;
  final Color? backgroundColor;

  const CustomAppBar({
    Key? key,
    this.rightIcon,
    this.onRightIconPressed,
    this.leftIcon,
    this.onLeftIconPressed,
    this.title,
    this.drawerIconColor,
    this.textStyle,
    this.backgroundColor,
    this.height = 120.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(height),
      child: Container(
        height: height,
        color: Palette.primary,
        alignment: Alignment.bottomLeft,
        padding: EdgeInsets.only(left: 16, bottom: 16), // optional padding
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          leading: leftIcon != null
              ? CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 20,
                  child: IconButton(
                    icon: Icon(leftIcon, color: Palette.whiteColor),
                    onPressed: onLeftIconPressed,
                  ),
                )
              : null,
          title: Text(
            title ?? '',
            style:
                textStyle ??
                Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 22,
                  color: Palette.whiteColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
          centerTitle: false,
          actions: rightIcon != null
              ? [
                  IconButton(
                    icon: Icon(rightIcon, color: Palette.blackColor),
                    onPressed: onRightIconPressed,
                  ),
                ]
              : null,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Palette.primary ?? Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.light,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
