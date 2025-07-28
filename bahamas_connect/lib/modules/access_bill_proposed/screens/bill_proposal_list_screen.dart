import 'dart:developer';

import 'package:bahamas_connect/components/bahamas_text_widget.dart';
import 'package:bahamas_connect/core/utils/app_date_time_formatter.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../core/services/local/local_config.dart';
import '../../../main.dart';
import '../../issues/widget/issues_reported_widgets.dart';
import '../providers/bill_provider.dart';
import '../widgets/proposal_widget.dart';
class BillProposalListScreen extends StatefulWidget {
  const BillProposalListScreen({super.key});

  @override
  State<BillProposalListScreen> createState() => _BillProposalListScreenState();
}

class _BillProposalListScreenState extends State<BillProposalListScreen> {
  final roles = sp?.getStringList(LocalConfig.roles);
  final TextEditingController queryController = TextEditingController();
  @override
  void initState() {

    // TODO: implement initState
    final billProvider = Provider.of<BillProposalsProvider>(context, listen: false);
    billProvider.billProposalList();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: "Bill Proposed"),
      body: Consumer<BillProposalsProvider>(builder: (context, billProposalsProvider, child) {
        final proposalsList = billProposalsProvider.filteredProposalList?.data.docs;
        log(proposalsList?.length.toString() ?? "No Value Found");
        return

        RefreshIndicator(

          onRefresh: () {
            return billProposalsProvider.billProposalList();

          },
          child: ListView(
            physics: AlwaysScrollableScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: BahamasTextFormField(
                        onChanged: (value) {
                          billProposalsProvider.searchProposal(value);
                        },
                        controller: queryController,
                        isValidator: false,
                        prefixIcon: Icon(Icons.search),
                        suffixIcon:
                       queryController.text != ''
                            ? InkWell(
                            onTap: () {
                             queryController
                                  .clear();
                             billProposalsProvider
                                  .searchProposal("");
                              FocusManager.instance.primaryFocus
                                  ?.unfocus();
                            },
                            child: Icon(Icons.cancel_outlined))
                            : SizedBox(),
                        hintText:
                        "Search by title, Status, or description",
                      ),
                    ),
                    // wSizedBox1,
                    // InkWell(
                    //   onTap: () {
                    //     // showFilterDialog(context);
                    //   },
                    //   child: Container(
                    //     height: 48,
                    //     width: 48,
                    //     decoration: BoxDecoration(
                    //       color: AppColors.primary,
                    //       shape: BoxShape.circle,
                    //     ),
                    //     padding: EdgeInsets.all(15),
                    //     child: Image.asset(AppAssets.filterIcon),
                    //   ),
                    // ),
                  ],
                ),
              ),
              hSizedBox1,
              if(billProposalsProvider.isLoading)
                Center(child: CircularProgressIndicator(),) ,
              proposalsList?.isEmpty ?? true? Center(child: BahamasTextWidget(text: "No Bill Proposal Found"),): Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: proposalsList?.length ?? 0,
                  itemBuilder: (context, index) {
                  final proposal = proposalsList?[index];
                  return  BillProposalWidget(status: proposal?.status ?? "N/a",
                    title: proposal?.title ?? "N/a",
                    id: proposal?.titleId ?? "N/a",
                    proposalId: proposal?.id ?? "N/a",dateTime: changeDateYMD(proposal!.dateProposed.toString()),);
                },),
              ),
            ],
          ),
        );



      },),
    );
  }
}
