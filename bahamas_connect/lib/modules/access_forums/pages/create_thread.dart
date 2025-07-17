import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_button.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../provider/thread_provider.dart';


class CreateNewThread extends StatefulWidget {
  final String forumId;
  const CreateNewThread({super.key, required this.forumId});

  @override
  State<CreateNewThread> createState() => _CreateNewThreadState();
}

class _CreateNewThreadState extends State<CreateNewThread> {
  final _threadKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<ThreadProvider>(context, listen: false);
      provider.setLoading(false);
      // provider.clearController();
      // provider.fetchCategoryList();
      // provider.category == "";
      // provider.clearVenueData();

      // provider.clearVenueData();
    },);

    super.initState();
  }
  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   final provider = Provider.of<IssueProvider>(context, listen: false);
  //   provider.clearVenueData();
  //
  //   super.dispose();
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Create Thread"),
      body: Consumer<ThreadProvider>(
          builder: (context, threadProvider, child) {
            return Form(
              autovalidateMode: AutovalidateMode.disabled,
              key: _threadKey,
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        hSizedBox1,
                        BahamasTextFormField(
                          autoValidateMode: AutovalidateMode.disabled,

                          controller:titleController ,
                          label: "Thread Title",
                          hintText: "Enter Thread Title",
                          validator: (value) {
                            if(value!.isEmpty){
                              return  "Please Enter Thread Title";

                            }
                            return null;
                          },
                          inputFormatters: [LengthLimitingTextInputFormatter(50)],
                        ),
                        BahamasTextFormField(
                          autoValidateMode: AutovalidateMode.disabled,

                          controller:contentController ,
                          // isValidator: true,

                          label: "Thread Content",
                          hintText: "Enter Thread Content",
                          maxLines:5,
                          validator: (value) {
                            if(value!.isEmpty){
                              return  "Please Enter Thread Content";

                            }
                            return null;
                          },
                          inputFormatters: [LengthLimitingTextInputFormatter(250)],
                        ),
                        // Padding(
                        //   padding: const EdgeInsets.only(
                        //       right: 12, top: 6, bottom: 8),
                        //   child: BahamasTextWidget(
                        //
                        //     text: "Issue Description",
                        //     fontSize: 14,
                        //     fontWeight: FontWeight.w600,
                        //     color: AppColors.blackBlue,
                        //   ),
                        // ),
                        // Container(
                        //   width: w,
                        //   height: 130,
                        //   padding: EdgeInsets.all(20),
                        //   decoration: BoxDecoration(
                        //     color: AppColors.white,
                        //     boxShadow: [
                        //       BoxShadow(
                        //         color: Colors.grey.withOpacity(0.4),
                        //         blurRadius: 4,
                        //         offset: Offset(0, 0),
                        //       ),
                        //     ],
                        //     borderRadius: BorderRadius.circular(12),
                        //   ),
                        //   child: Column(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       crossAxisAlignment: CrossAxisAlignment.start,
                        //       children: [
                        //         hSizedBox1,
                        //
                        //         // BahamasTextWidget(
                        //         //
                        //         //   text: "Enter Issue Description",
                        //         //   fontSize: 14,
                        //         //   fontWeight: FontWeight.w600,
                        //         //   color: Colors.grey.shade600,
                        //         // ),
                        //       ]
                        //   ),
                        // ),
                        SizedBox(height: 20.h),



                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [




                           threadProvider.isLoading ? Center(child: CircularProgressIndicator(),): BahamasButton(
                              height: 55.sp,
                              radius: BorderRadius.circular(98),
                              width: MediaQuery.of(context).size.width,
                              onTap: () {
                                if(_threadKey.currentState?.validate() ?? false){
                                        Map<String , dynamic> data = {
                                          "title" : titleController.text,
                                          "content": contentController.text,
                                          "forum_id" : widget.forumId
                                        };
                                    threadProvider.createThread(data).then((value) {
                                      Navigator.pop(context);
                                    },);
                                }
                                // Navigator.push(context,MaterialPageRoute(builder: (context)=> SubmissionConfirmationScreen()));
                              },
                              buttonText: "Create Thread",
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          }),
    );


  }

}
