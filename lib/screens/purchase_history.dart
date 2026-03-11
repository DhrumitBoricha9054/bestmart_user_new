import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/data_model/purchase_history_response.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/history_repository.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
class PurchaseHistory extends StatefulWidget {
  const PurchaseHistory({Key? key}) : super(key: key);

  @override
  State<PurchaseHistory> createState() => _PurchaseHistoryState();
}

class _PurchaseHistoryState extends State<PurchaseHistory> {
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
    PurchaseHistoryResponse master =
        await HistoryRepository().getPurchaseHistoryList(user_id.$);
    if (master != null) {
      if (master.success ?? true) {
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
      fontWeight: FontWeight.w600,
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
          AppLocalizations.of(context)!.purchase_history,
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
                  child: Text(AppLocalizations.of(context)!.no_purchase_history),
                )
              : ListView.separated(
                  padding: EdgeInsets.all(16),
                  itemBuilder: (context, index) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    decoration: BoxDecorations.buildBoxDecoration_1(),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!
                                            .package_colon,
                                        style: title,
                                      ),
                                      Text(
                                        '${historyList[index].packageName}',
                                        style: subtitle,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!
                                            .pin_code_colon,
                                        style: title,
                                      ),
                                      Flexible(
                                        child: Text(
                                          '${historyList[index].pincode}',
                                          style: subtitle,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!
                                            .purchase_mode_colon,
                                        style: title,
                                      ),
                                      Text(
                                        '${historyList[index].paymentMethod}',
                                        style: subtitle,
                                        softWrap: true,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                historyList[index].status == 'captured' || historyList[index].status == 'pending' || historyList[index].status == 'Completed'
                                    ? CircleAvatar(
                                        radius: 12,
                                        backgroundColor: MyTheme.green,
                                        child: Icon(
                                          Icons.done,
                                          size: 20,
                                          color: MyTheme.white,
                                        ),
                                      )
                                    : CircleAvatar(
                                        radius: 12,
                                        backgroundColor: MyTheme.red,
                                        child: Icon(
                                          Icons.close,
                                          size: 20,
                                          color: MyTheme.white,
                                        ),
                                      ),
                                SizedBox(height: 10),
                                Text(
                                  '${historyList[index].amount}',
                                  style: TextStyle(
                                    color: MyTheme.dark_font_grey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Text(
                              AppLocalizations.of(context)!.purchase_colon,
                              style: TextStyle(
                                color: MyTheme.medium_grey,
                              ),
                            ),
                            Text(
                              getFormatedDate(
                                  '${historyList[index].startDate}'),
                              style: TextStyle(
                                color: MyTheme.green,
                              ),
                            ),
                            Spacer(),
                            Text(
                              'Expiry : ',
                              style: TextStyle(
                                color: MyTheme.medium_grey,
                              ),
                            ),
                            Text(
                              getFormatedDate(
                                  '${historyList[index].expiryDate}'),
                              style: TextStyle(
                                color: MyTheme.red,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: historyList.length,
                ),
    );
  }
}
