import 'package:bahamas_connect/generated/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BahamasButton extends StatelessWidget {
  final GestureTapCallback? onTap;
  final double? width;
  final double? height;
  final double? textSize;
  final String buttonText;
  final Color? buttonColor;
  final Color? borderColor;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextStyle? textStyle;
  final BorderRadius? radius;
  final Widget? prefixIcon;
  final bool isLoading; // Add loading state

  const BahamasButton({
    super.key,
    required this.onTap,
    this.width,
    this.height,
    this.textSize,
    required this.buttonText,
    this.buttonColor,
    this.borderColor,
    this.textColor,
    this.textStyle,
    this.radius,
    this.isLoading = false,
    this.fontWeight,
    this.prefixIcon, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 50,
        width: width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border:
              Border.all(width: 1, color: borderColor ?? AppColors.transparent),
          color: buttonColor ?? AppColors.primary,
          borderRadius: radius ?? BorderRadius.circular(5),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white, // Adjust as needed
                  strokeWidth: 2.0,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: prefixIcon ?? SizedBox.shrink(),
                  ),
                  Text(
                    buttonText,
                    textAlign: TextAlign.center,
                    style: textStyle ??
                        GoogleFonts.montserrat(
                          color: textColor ?? AppColors.white,
                          fontWeight: fontWeight ?? FontWeight.w600,
                          fontSize: textSize ?? 18,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}
