import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/utils/app_colors.dart';

class BahamasTextWidget extends StatelessWidget {
  final String? text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration decoration;
  final double? letterSpacing;
  final double? height;
  final TextDirection? textDirection;
  final TextStyle? styleOverride;

  const BahamasTextWidget({
    super.key,
    required this.text,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w500,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration = TextDecoration.none,
    this.letterSpacing,
    this.height,
    this.textDirection,
    this.styleOverride,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color ?? AppColors.blackBlue,
      decoration: decoration,
      letterSpacing: letterSpacing,
      height: height,
    );

    return Text(
      text ?? "N/A",
      style: styleOverride ?? defaultStyle,
      textAlign: textAlign ?? TextAlign.center,
      maxLines: maxLines,
      overflow: overflow,
      textDirection: textDirection,
    );
  }
}
