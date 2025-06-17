
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/sizes_box.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/utils/app_colors.dart';


class BahamasDropDown extends StatelessWidget {
  final List<String>? items;
  final String? hintText;
  final Color? borderColor;
  final Function(String?) onChanged; // Change here to accept a nullable String
  final double? headerPadding;
  final String? initialItem;
  final bool isSearch;
  final double? radiusTop;
  final double? radiusBottom;
  final Widget? label;
  final SingleSelectController<String>? textEditingController;

  const BahamasDropDown(
      {super.key,
        required this.items,
        this.hintText,
        this.initialItem,
        this.textEditingController,
        this.borderColor,
        this.headerPadding,
        this.isSearch = false,
        required this.onChanged,
        this.radiusTop = 12,
        this.radiusBottom = 12,
        this.label});

  @override
  Widget build(BuildContext context) {
    return isSearch
        ? Container(

      // decoration: BoxDecoration(
      //     color: AppColors.white,
      //     borderRadius: BorderRadius.only(
      //       topRight: Radius.circular(radiusTop!),
      //       topLeft: Radius.circular(radiusTop!),
      //       bottomLeft: Radius.circular(radiusBottom!),
      //       bottomRight: Radius.circular(radiusBottom!),
      //     )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          hSizedBox,
          if (label != null)
            Padding(
              padding:
              const EdgeInsets.only(left: 12.0, right: 12, top: 6),
              child: label!,
            ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(radiusTop!),
                topLeft: Radius.circular(radiusTop!),
                bottomLeft: Radius.circular(radiusBottom!),
                bottomRight: Radius.circular(radiusBottom!),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  blurRadius: 4,
                  offset: Offset(0, 0),
                ),

              ],
            ),
            child: CustomDropdown<String>.search(
              controller: textEditingController,

              decoration: CustomDropdownDecoration(

                headerStyle: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                listItemStyle: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                closedFillColor: AppColors.white,
                expandedFillColor: AppColors.white,
                hintStyle: GoogleFonts.montserrat(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.placeholder),
                // hintStyle: Theme.of(context)
                //     .textTheme
                //     .titleMedium
                //     ?.copyWith(
                //         fontSize: 14,
                //         fontWeight: FontWeight.w400,
                //         color: AppColors.black),
                errorStyle: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.red),
              ),

              initialItem: initialItem ?? items?[0],
              excludeSelected: false,

              hintText: hintText ?? 'hint text',

              items: items,
              onChanged: onChanged, // No change needed here
              overlayHeight: MediaQuery.of(context).size.height * 0.5,
              closedHeaderPadding: EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: headerPadding ?? 10.0),
            ),
          ),
        ],
      ),
    )
        : Container(
      // decoration: BoxDecoration(
      //
      //     color: AppColors.white,
      //     borderRadius: BorderRadius.only(
      //       topRight: Radius.circular(radiusTop!),
      //       topLeft: Radius.circular(radiusTop!),
      //       bottomLeft: Radius.circular(radiusBottom!),
      //       bottomRight: Radius.circular(radiusBottom!),
      //     )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.only(right: 12, top: 6, bottom: 8),
              child: label!,
            ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(radiusTop!),
                topLeft: Radius.circular(radiusTop!),
                bottomLeft: Radius.circular(radiusBottom!),
                bottomRight: Radius.circular(radiusBottom!),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  blurRadius: 4,
                  offset: Offset(0, 0),
                ),

              ],
            ),
            child: CustomDropdown<String>(
              decoration: CustomDropdownDecoration(

                closedFillColor: AppColors.white,
                expandedFillColor: AppColors.white,
                headerStyle: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                listItemStyle: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                hintStyle: GoogleFonts.montserrat(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.placeholder),
                // hintStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                //     fontSize: 14,
                //     fontWeight: FontWeight.w300,
                //     color: AppColors.black),
                errorStyle: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.red),
              ),
              initialItem: initialItem,
              excludeSelected: false,
              hintText: hintText ?? 'hint text',
              items: items,

              onChanged: onChanged, // No change needed here
              closedHeaderPadding: EdgeInsets.symmetric(
                  vertical: 12.0, horizontal: headerPadding ?? 10.0),
            ),
          ),
        ],
      ),
    );
  }
}
