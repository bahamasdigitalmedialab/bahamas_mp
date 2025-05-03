import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';

class BahamasModal extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final Color? topColor;
  final IconData? iconData;
  final VoidCallback? onButtonPressed;

  const BahamasModal({
    Key? key,
    required this.title,
    required this.message,
    required this.buttonText,
    this.onButtonPressed,
    this.topColor,
    this.iconData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: screenWidth * 0.9,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        color: AppColors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Transform.translate(
                        offset: Offset(0, -15),
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: topColor ?? AppColors.secondary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              iconData ?? Icons.check_rounded,
                              color: AppColors.white,
                              size: 70,
                            ),
                          ),
                        ),
                      ),
                      BahamasTextWidget(
                        text: title,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                      const SizedBox(height: 8),
                      BahamasTextWidget(
                        text: message,
                        fontSize: 16,
                        color: AppColors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                      const SizedBox(height: 24),
                      BahamasButton(
                        radius: BorderRadius.circular(98),
                        onTap: onButtonPressed ??
                            () => Navigator.of(context).pop(),
                        buttonText: buttonText,
                      ),
                      hSizedBox2,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
