import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/modules/terms_and_policies/provider/term_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  @override
  void initState() {
    final termProvider = Provider.of<TermProvider>(context, listen: false);
    termProvider.fetchContent("about-us");
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "About Us"),
      body: Consumer<TermProvider>(
        builder: (context, value, child) {
          return value.isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: Column(
                      children: [
                        Consumer<TermProvider>(
                          builder: (context, value, child) {
                            final data = value.termContent?.data;
                            return data == null
                                ? Center(
                                    child: BahamasTextWidget(
                                        text: "No Data Found"),
                                  )
                                : Html(
                                    doNotRenderTheseTags: {"<br>"},
                                    data: data.description);
                            // return BahamasTextWidget(
                            //   textAlign: TextAlign.justify,
                            //   text: data?.description,
                            //   color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
                            // );
                          },
                        ),
                        SizedBox(height: 20.h),
                        // BahamasTextWidget(
                        //   textAlign: TextAlign.justify,
                        //   text:"Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus Lorem ipsum dolor sit amet consectetur. Nec pharetra sit vitae eros posuere. In nulla quis rhoncus.",
                        //   color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
                        // ),
                        // SizedBox(height: 20.h),
                        // BahamasTextWidget(
                        //   textAlign: TextAlign.justify,
                        //   text: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi." ,
                        //   color: AppColors.grey,fontSize: 14.sp,fontWeight: FontWeight.w500,
                        // ),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
