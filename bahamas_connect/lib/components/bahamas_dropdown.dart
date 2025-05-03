// import 'package:bahamas_connect/components/sizes_box.dart';
// import 'package:bahamas_connect/generated/app_colors.dart';
// import 'package:flutter/material.dart';

// class BaseDropDown extends StatelessWidget {
//   final List<String>? items;
//   final String? hintText;
//   final Color? borderColor;
//   final Function(String?) onChanged; // Change here to accept a nullable String
//   final double? headerPadding;
//   final String? initialItem;
//   final bool isSearch;
//   final double? radiusTop;
//   final double? radiusBottom;
//   final Widget? label;
//   final SingleSelectController<String>? textEditingController;

//   const BaseDropDown(
//       {super.key,
//       required this.items,
//       this.hintText,
//       this.initialItem,
//       this.textEditingController,
//       this.borderColor,
//       this.headerPadding,
//       this.isSearch = false,
//       required this.onChanged,
//       this.radiusTop = 8,
//       this.radiusBottom = 8,
//       this.label});

//   @override
//   Widget build(BuildContext context) {
//     return isSearch
//         ? Container(
//             decoration: BoxDecoration(
//                 color: AppColors.colorSecondary,
//                 borderRadius: BorderRadius.only(
//                   topRight: Radius.circular(radiusTop!),
//                   topLeft: Radius.circular(radiusTop!),
//                   bottomLeft: Radius.circular(radiusBottom!),
//                   bottomRight: Radius.circular(radiusBottom!),
//                 )),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 hSizedBox,
//                 if (label != null)
//                   Padding(
//                     padding:
//                         const EdgeInsets.only(left: 12.0, right: 12, top: 6),
//                     child: label!,
//                   ),
//                 CustomDropdown<String>.search(
//                   controller: textEditingController,

//                   decoration: CustomDropdownDecoration(
//                     headerStyle: Theme.of(context)
//                         .textTheme
//                         .titleMedium
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.colorBlack),
//                     listItemStyle: Theme.of(context)
//                         .textTheme
//                         .titleSmall
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.colorBlack),
//                     closedFillColor: AppColors.colorSecondary,
//                     expandedFillColor: AppColors.colorSecondary,
//                     hintStyle: Theme.of(context)
//                         .textTheme
//                         .titleMedium
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.colorBlack),
//                     errorStyle: Theme.of(context)
//                         .textTheme
//                         .titleLarge
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.redColor),
//                   ),

//                   initialItem: initialItem ?? items?[0],
//                   excludeSelected: false,

//                   hintText: hintText ?? 'hint text',
//                   items: items,
//                   onChanged: onChanged, // No change needed here
//                   overlayHeight: MediaQuery.of(context).size.height * 0.5,
//                   closedHeaderPadding: EdgeInsets.symmetric(
//                       vertical: 12.0, horizontal: headerPadding ?? 10.0),
//                 ),
//               ],
//             ),
//           )
//         : Container(
//             decoration: BoxDecoration(
//                 color: AppColors.colorSecondary,
//                 borderRadius: BorderRadius.only(
//                   topRight: Radius.circular(radiusTop!),
//                   topLeft: Radius.circular(radiusTop!),
//                   bottomLeft: Radius.circular(radiusBottom!),
//                   bottomRight: Radius.circular(radiusBottom!),
//                 )),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (label != null)
//                   Padding(
//                     padding:
//                         const EdgeInsets.only(left: 12.0, right: 12, top: 6),
//                     child: label!,
//                   ),
//                 CustomDropdown<String>(
//                   decoration: CustomDropdownDecoration(
//                     closedFillColor: AppColors.colorSecondary,
//                     expandedFillColor: AppColors.colorSecondary,
//                     headerStyle: Theme.of(context)
//                         .textTheme
//                         .titleMedium
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.colorBlack),
//                     listItemStyle: Theme.of(context)
//                         .textTheme
//                         .titleSmall
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.colorBlack),
//                     hintStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w300,
//                         color: AppColors.colorBlack),
//                     errorStyle: Theme.of(context)
//                         .textTheme
//                         .titleLarge
//                         ?.copyWith(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.redColor),
//                   ),
//                   initialItem: initialItem,
//                   excludeSelected: false,
//                   hintText: hintText ?? 'hint text',
//                   items: items,
//                   onChanged: onChanged, // No change needed here
//                   closedHeaderPadding: EdgeInsets.symmetric(
//                       vertical: 12.0, horizontal: headerPadding ?? 10.0),
//                 ),
//               ],
//             ),
//           );
//   }
// }
