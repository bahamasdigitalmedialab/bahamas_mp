import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import '../../../core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Prevent leading spaces
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    }
    return newValue;
  }
}

class BahamasTextFormField extends StatelessWidget {
  final Color? cursorColor;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? fillColor;
  final Color? hintColor;
  final bool showBorder;
  final bool? filled;
  final bool? isDense;
  final TextInputType? keyboardType;
  final bool obscureText;
  final InputBorder? border;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool? readOnly;
  final String? prefixText;
  final String? hintText;
  final AutovalidateMode? autoValidateMode;
  final bool isPassword;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final Widget? prefixIcon;
  final bool? enabled;
  final int? maxLines;
  // final Key? textFieldKey;
  final FocusNode? focusNode;
  final Function()? onVisibilityIconTap;
  final void Function()? ontap;
  final TextAlign textAlign;
  final double? radiusTop;
  final double? radiusBottom;
  final bool isValidator;
  final String? label;
  final TextEditingController? controller;
  final EdgeInsetsGeometry? contentPadding;

  const BahamasTextFormField({
    super.key,
    this.cursorColor = AppColors.black,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.keyboardType,
    this.focusNode,
    this.ontap,
    this.isValidator = true,
    this.readOnly,
    this.obscureText = false,
    this.showBorder = true,
    this.border,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.isDense,
    this.label,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.prefixText,
    this.isPassword = false,
    this.inputFormatters,
    this.contentPadding,
    this.textInputAction,
    this.prefixIcon,
    this.enabled,
    this.maxLines = 1,
    this.hintText,
    // this.textFieldKey,
    this.onVisibilityIconTap,
    this.fillColor = Colors.white,
    this.filled = true,
    this.hintColor = AppColors.black,
    this.textAlign = TextAlign.start,
    this.radiusTop = 8,
    this.radiusBottom = 8,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        // Request focus when the container is tapped
        if (focusNode != null) {
          focusNode!.requestFocus();
        } else if (ontap != null) {
          ontap!();
        }
      },
      child: Container(
        // padding: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
            color: AppColors.transparent,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(radiusTop!),
              topLeft: Radius.circular(radiusTop!),
              bottomLeft: Radius.circular(radiusBottom!),
              bottomRight: Radius.circular(radiusBottom!),
            )),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            hSizedBox,
            if (label != null)
              Padding(
                padding: const EdgeInsets.only(right: 12, top: 6, bottom: 8),
                child: BahamasTextWidget(
                  text: label!,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackBlue,
                ),
              ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.4),
                    blurRadius: 4,
                    offset: Offset(0, 0),
                  ),
                ],
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextFormField(
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                readOnly: readOnly ?? false,
                onTap: ontap,
                // key: textFieldKey,
                textAlign: textAlign,
                controller: controller,
                cursorColor: cursorColor,
                keyboardType: keyboardType,
                obscureText: obscureText,
                validator: isValidator
                    ? (value) {
                        if (validator != null) {
                          return validator!(value);
                        }
                        if (value == null || value.trim().isEmpty) {
                          return 'This field cannot be empty';
                        }

                        return null;
                      }
                    : null,

                enabled: enabled,
                maxLines: maxLines,
                onChanged: onChanged,
                autovalidateMode: autoValidateMode,
                inputFormatters: [
                  NoLeadingSpaceFormatter(),
                  if (inputFormatters != null) ...inputFormatters!,
                ],

                textInputAction: textInputAction,
                textAlignVertical: TextAlignVertical.center,
                expands: false,
                decoration: InputDecoration(
                  isDense: isDense,
                  border: border,
                  filled: filled,
                  fillColor: fillColor,
                  errorMaxLines: 3,
                  hintText: hintText,
                  hintStyle: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.placeholder),
                  suffixIcon: isPassword
                      ? InkWell(
                          onTap: onVisibilityIconTap,
                          child: obscureText
                              ? Icon(Icons.visibility_off_outlined,
                                  color: AppColors.black)
                              : Icon(Icons.visibility_outlined,
                                  color: AppColors.black))
                      : suffixIcon,
                  prefixIcon: prefixIcon,
                  prefixText: prefixText,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  prefixStyle: const TextStyle(fontSize: 16),
                  contentPadding: contentPadding ??
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                  isCollapsed: false,
                  errorStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
