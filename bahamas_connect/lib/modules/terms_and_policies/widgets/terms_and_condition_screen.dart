import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_text_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../provider/term_provider.dart';

class TermsAndConditionScreen extends StatefulWidget {
  const TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() =>
      _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        final termProvider = Provider.of<TermProvider>(context, listen: false);
        termProvider.fetchContent("terms-and-condition");
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Terms & Conditions"),
      body: Consumer<TermProvider>(
        builder: (context, value, child) {
          final data = value.termContent?.data;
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
                        data == null
                            ? Center(
                                child: BahamasTextWidget(text: "No Data Found"),
                              )
                            : Html(data: data.description),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
