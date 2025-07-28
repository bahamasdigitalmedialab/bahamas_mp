import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:image_picker/image_picker.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import 'package:bahamas_connect/modules/manage_policy/provider/policy_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddNewPolicyScreen extends StatefulWidget {
  AddNewPolicyScreen({super.key});

  @override
  State<AddNewPolicyScreen> createState() => _AddNewPolicyScreenState();
}

class _AddNewPolicyScreenState extends State<AddNewPolicyScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final policyprovider =
          Provider.of<PolicyProvider>(context, listen: false);
      await policyprovider.disponseValue();
    });
    // policyprovider.clearImage();
    super.initState();
  }

  bool _emojiShowing = false;
  final FocusNode _focusNode = FocusNode();
  void _toggleEmojiPicker() {
    if (_emojiShowing) {
      // Show keyboard
      // FocusScope.of(context).requestFocus(_focusNode);

    } else {
      // Hide keyboard
      FocusScope.of(context).unfocus();
      SystemChannels.textInput.invokeMethod('TextInput.hide');
    }

    setState(() {
      _emojiShowing = !_emojiShowing;
    });
  }

  void _onEmojiSelected(Emoji emoji) {
    final policyProvider = Provider.of<PolicyProvider>(context, listen: false);

    policyProvider.policyContentController
      ..text += emoji.emoji
      ..selection = TextSelection.fromPosition(
        TextPosition(offset: policyProvider.policyContentController.text.length),
      );
  }

  @override
  Widget build(BuildContext context) {
    final policyProvider = Provider.of<PolicyProvider>(context, listen: false);

    return PopScope(
      canPop: !_emojiShowing,
      onPopInvokedWithResult: (didPop, result) {
        if (_emojiShowing) {
          _toggleEmojiPicker();
        }
      },
      child: Scaffold(
        appBar: CommonAppbar(title: 'Add new policy'),
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Consumer<PolicyProvider>(
                builder: (context, provider, _) {
                  return Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BahamasTextFormField(
                            label: "Policy Title",
                            hintText: "Enter policy title",
                            controller: policyProvider.titleController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please Enter Policy Title";
                              }
                              return null;
                            },
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(30)
                            ],
                          ),
                          BahamasTextFormField(
                            label: "Policy Description",
                            hintText: "Enter small description",
                            maxLines: 5,
                            controller: policyProvider.descriptionController,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 7.h),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please Enter Policy Description";
                              }
                              return null;
                            },
                          ),
                          BahamasTextFormField(
                            label: "Full Policy Content",
                            hintText: "Enter policy content",
                            maxLines: 5,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(300)
                            ],
                            onChanged: (val) {
                              policyProvider.policyProviderSS();
                            },
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Please Enter Policy Content";
                              }
                              return null;
                            },
                            controller: policyProvider.policyContentController,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 7.h),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              InkWell(
                                onTap: _toggleEmojiPicker,
                                child: Image.asset(AppAssets.iconEmoji,
                                    height: 12.w, width: 12.w),
                              ),
                              SizedBox(width: 15.w),
                              InkWell(
                                onTap: () {
                                  policyProvider.policyContentController
                                    ..text += "#"
                                    ..selection = TextSelection.fromPosition(
                                      TextPosition(
                                          offset: policyProvider
                                              .policyContentController.text.length),
                                    );
                                },
                                child: Image.asset(AppAssets.iconHess,
                                    height: 12.w, width: 12.w),
                              ),
                              SizedBox(width: 15.w),
                              InkWell(
                                onTap: () {
                                  policyProvider.pickImage(ImageSource.gallery);
                                  // _pickImage(ImageSource.gallery);
                                },
                                child: Image.asset(AppAssets.iconChane,
                                    height: 12.w, width: 12.w),
                              ),
                              Spacer(),
                              Consumer<PolicyProvider>(
                                builder: (BuildContext context, controller,
                                        Widget? child) =>
                                    Text(
                                        "${controller.policyContentController.text.length}/300",
                                        style: GoogleFonts.montserrat(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.grey)),
                              )
                            ],
                          ),
                          if (policyProvider.imageUrl != null)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Image.network(policyProvider.imageUrl!,
                                  height: 100),
                            )
                          else if (policyProvider.imageFile != null)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Image.file(policyProvider.imageFile!,
                                  height: 100),
                            ),
                          SizedBox(height: 20.h),
                          BahamasTextWidget(
                              text: "Category Tags",
                              color: AppColors.blackBlue,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
                          SizedBox(height: 10.h),
                          Consumer<PolicyProvider>(
                            builder: (BuildContext context, controller,
                                Widget? child) {
                              return Container(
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
                                child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15.w),
                                    child: CustomDropdown<String>.multiSelect(
                                      hintText: "Select Category",

                                      onListChanged: (values) {
                                        log("Selected roles: $values");
                                        policyProvider.categoryTags = values;
                                        log("Selected roles: ${policyProvider.categoryTags}"); // Make sure you have this field
                                      },

                                      // controller: mpTeamProvider.roleMultiSelectController,
                                      listValidator: (selected) =>
                                          selected == null
                                              ? "Please select a role"
                                              : null,
                                      items: policyProvider.categoryList,
                                      //   onChanged: (p0) {
                                      //   log("this is selected value $p0");
                                      //   mpTeamProvider.roleController.text = p0!;
                                      //   mpTeamProvider.selectedRole = p0;
                                      //   // mpTeamProvider.setSelectedRole(p0!);
                                      // },
                                    )
                                    // DropdownButton(
                                    //   hint: Text('Radio'),
                                    //   isExpanded: true,
                                    //   underline: SizedBox(),
                                    //   value:'',
                                    //   icon: Icon(Icons.keyboard_arrow_down_outlined, color: AppColors.blackBlue, size: 27.r),
                                    //   items: [
                                    //
                                    //   ],
                                    //   onChanged: (value) {
                                    //
                                    //   },
                                    // ),
                                    ),
                              );
                            },
                          ),
                          SizedBox(height: 20.h),
                          BahamasTextWidget(
                              text: "Effective Date",
                              color: AppColors.blackBlue,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600),
                          SizedBox(height: 10.h),
                          Consumer<PolicyProvider>(
                            builder: (BuildContext context, controller,
                                Widget? child) {
                              return Container(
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
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15.w, vertical: 17.h),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      BahamasTextWidget(
                                          text: controller.selectedDate != null
                                              ? DateFormat(
                                                      'dd MMM yyyy, HH:mm a')
                                                  .format(
                                                      controller.selectedDate!)
                                              : "Select date",
                                          color: controller.selectedDate != null
                                              ? AppColors.blackBlue
                                              : AppColors.placeholder,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500),
                                      GestureDetector(
                                          onTap: () =>
                                              controller.pickDate(context),
                                          child: Image.asset(
                                              AppAssets.iconCalender2,
                                              height: 20.w,
                                              width: 20.w)),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 30.h),
                          policyProvider.isButtonLoading
                              ? Center(
                                  child: CircularProgressIndicator(),
                                )
                              : BahamasButton(
                                  textStyle: GoogleFonts.montserrat(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16.sp,
                                  ),
                                  radius: BorderRadius.circular(100.r),
                                  onTap: () {
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      policyProvider.createPolicy(
                                          policyProvider.imageUrl);
                                    }
                                  },
                                  buttonText: 'Publish'),
                          SizedBox(height: 40.h),
                          if (_emojiShowing) SizedBox(height: 256.h),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Offstage(
              offstage: !_emojiShowing,
              child: EmojiPicker(
                textEditingController: policyProvider.policyContentController,
                config: Config(
                  height: 256,
                  checkPlatformCompatibility: true,
                  viewOrderConfig: const ViewOrderConfig(),
                  emojiViewConfig: EmojiViewConfig(
                    // Issue: https://github.com/flutter/flutter/issues/28894
                    emojiSizeMax: 28 *
                        (foundation.defaultTargetPlatform == TargetPlatform.iOS
                            ? 1.2
                            : 1.0),
                  ),
                  skinToneConfig: const SkinToneConfig(),
                  categoryViewConfig: const CategoryViewConfig(),
                  bottomActionBarConfig: const BottomActionBarConfig(),
                  searchViewConfig: const SearchViewConfig(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
