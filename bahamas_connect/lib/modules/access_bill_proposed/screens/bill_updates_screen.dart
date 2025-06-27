import 'package:bahamas_connect/components/Common_appbar.dart';
import 'package:bahamas_connect/components/bahamas_button.dart';
import 'package:bahamas_connect/components/bahamas_text_field.dart';
import 'package:bahamas_connect/modules/access_bill_proposed/providers/bill_provider.dart';
import 'package:bahamas_connect/modules/mp_team/provider/mp_team_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BillUpdatesScreen extends StatefulWidget {
  const BillUpdatesScreen({super.key});

  @override
  State<BillUpdatesScreen> createState() => _BillUpdatesScreenState();
}

class _BillUpdatesScreenState extends State<BillUpdatesScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final billProvider = context.read<BillProposalsProvider>();
      billProvider.controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    String id = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: CommonAppbar(title: "Add Updates"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Consumer<BillProposalsProvider>(
            builder: (context, issueReportProvider, child) {
              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Full name
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          BahamasTextFormField(
                            maxLines: null,
                            keyboardType: TextInputType.multiline,
                            controller: issueReportProvider.controller,
                            label: "Description",
                            hintText: "Enter Descriptions for the Update",
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Description is required";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    issueReportProvider.isLoading
                        ? Center(
                            child: CircularProgressIndicator(),
                          )
                        : Container(
                            margin: EdgeInsets.only(bottom: 40),
                            child: BahamasButton(
                              height: 55,
                              radius: BorderRadius.circular(98),
                              width: MediaQuery.of(context).size.width,
                              onTap: () {
                                print(id);
                                issueReportProvider.changeProposalStatus(
                                    context,
                                    id,
                                    "Resolved",
                                    issueReportProvider.controller.text.trim());
                              },
                              textSize: 16,
                              buttonText: "Submit",
                            ),
                          ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
