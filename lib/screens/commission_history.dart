import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/data_model/commission_history_response.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/history_repository.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../helpers/shared_value_helper.dart';

class CommissionHistory extends StatefulWidget {
  const CommissionHistory({Key? key}) : super(key: key);

  @override
  State<CommissionHistory> createState() => _CommissionHistoryState();
}

class _CommissionHistoryState extends State<CommissionHistory> {
  List<HistoryData> historyList = [];
  bool isLoading = false;

  @override
  void initState() {
    getDataFromApi();
    super.initState();
  }

  getDataFromApi() async {
    isLoading = true;
    setState(() {});
    CommissionHistoryResponse master =
        await HistoryRepository().getCommissionHistoryList(user_id.$);
    if (master != null) {
      if (master.success) {
        historyList = master.historyData;
      } else {
        historyList.clear();
      }
    }
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final title = TextStyle(
      color: MyTheme.medium_grey,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );

    final subtitle = TextStyle(
      color: MyTheme.dark_font_grey,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: UsefulElements.backButton(context),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.commission_history,
          style: TextStyle(
            fontSize: 16,
            color: MyTheme.dark_font_grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0.0,
        titleSpacing: 0,
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyTheme.accent_color,
              ),
            )
          : historyList.isEmpty
              ? Center(
                  child:
                      Text(AppLocalizations.of(context)!.no_commission_history),
                )
              : ListView.separated(
                  padding: EdgeInsets.all(16),
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: historyList.length,
                  itemBuilder: (context, index) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    decoration: BoxDecorations.buildBoxDecoration_1(),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          child: Text(
                            getFormattedRechargeListIndex(index),
                            style: TextStyle(
                                color: MyTheme.dark_font_grey,
                                fontSize: 12,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    getFormatedDate(
                                        '${historyList[index].date}'),
                                    style: TextStyle(
                                      color: MyTheme.dark_font_grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    'Rs ${historyList[index].amount}',
                                    style: TextStyle(
                                      color: MyTheme.green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppLocalizations.of(context)!
                                              .seller_name_colon,
                                          style: title,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!
                                              .contact_no_colon,
                                          style: title,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!
                                              .email_colon,
                                          style: title,
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!
                                              .package_colon,
                                          style: title,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${historyList[index].sellerName}',
                                          style: subtitle,
                                        ),
                                        Text(
                                          '${(historyList[index].contactNo == null || historyList[index].contactNo.isEmpty) ? "NA" : historyList[index].contactNo}',
                                          style: subtitle,
                                        ),
                                        Text(
                                          '${historyList[index].email}',
                                          style: subtitle,
                                        ),
                                        Text(
                                          '${historyList[index].sellerPack}',
                                          style: subtitle,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }

  getFormattedRechargeListIndex(int index) {
    int num = index + 1;
    var txt = num.toString().length == 1
        ? "# 0" + num.toString()
        : "#" + num.toString();
    return txt;
  }
}
