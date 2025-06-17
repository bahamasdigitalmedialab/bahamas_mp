import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/utils/app_colors.dart';

class CommonAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? actions;
  final String title;
  final bool? isCenter;
  final VoidCallback? onTap;

  const CommonAppbar({
    super.key,
    this.actions,
    required this.title,
    this.isCenter,
    this.onTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.h,
      // padding: const EdgeInsets.only(top: 0, left: 15, right: 15),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: isCenter ?? true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: onTap ?? () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.blackBlue,size: 21,
          ),
        ),
        title: BahamasTextWidget(
          textAlign: TextAlign.start,
          text: title,
          fontSize: 16,
          maxLines: 2,
// overflow: TextOverflow.visible,
          fontWeight: FontWeight.w700,
        ),
        actions: [actions ?? const SizedBox.shrink()],
      ),
    );
  }
}
