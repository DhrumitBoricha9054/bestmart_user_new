import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/product_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../data_model/product_details_response.dart';
import '../helpers/shared_value_helper.dart';
import '../repositories/product_repository.dart';
import '../screens/chat_view.dart';
import '../screens/login.dart';
import '../screens/send_inquiry.dart';

class MiniProductCard extends StatefulWidget {
  int id;
  String image;
  String name;
  String main_price;
  String stroked_price;
  bool has_discount;
  String sellerName;
  String sellerAddress;
  String? isAskPrice;

  MiniProductCard({
    Key? key,
    required this.id,
    required this.image,
    required this.name,
    required this.main_price,
    required this.stroked_price,
    required this.has_discount,
    required this.sellerName,
    required this.sellerAddress,
    this.isAskPrice,
  }) : super(key: key);

  @override
  _MiniProductCardState createState() => _MiniProductCardState();
}

class _MiniProductCardState extends State<MiniProductCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return ProductDetails(id: widget.id);
        }));
      },
      child: Container(
        width: 135,
        decoration: BoxDecorations.buildBoxDecoration_1(),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                    width: double.infinity,
                    child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(6), bottom: Radius.zero),
                        child: FadeInImage.assetNetwork(
                          placeholder: 'assets/placeholder.png',
                          image: widget.image,
                          fit: BoxFit.contain,
                        ))),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8, 4, 8, 6),
                child: Text(
                  widget.name,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                      color: MyTheme.font_grey,
                      fontSize: 12,
                      height: 1,
                      fontWeight: FontWeight.w400),
                ),
              ),
              widget.has_discount
                  ? Padding(
                      padding: EdgeInsets.fromLTRB(8, 0, 8, 0),
                      child: Text(
                        widget.stroked_price,
                        maxLines: 1,
                        style: TextStyle(
                            decoration: TextDecoration.lineThrough,
                            color: MyTheme.medium_grey,
                            fontSize: 13,
                            fontWeight: FontWeight.w600),
                      ),
                    )
                  : Container(),
              if (widget.isAskPrice == null && widget.isAskPrice != "1")
                Padding(
                  padding: EdgeInsets.fromLTRB(8, 0, 8, 0),
                  child: Text(
                    widget.main_price,
                    maxLines: 1,
                    style: TextStyle(
                        color: MyTheme.accent_color,
                        fontSize: 16,
                        height: 1.2,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              if (widget.isAskPrice != null && widget.isAskPrice == "1")
                InkWell(
                  onTap: () {
                    // Navigator.push(context, Se);
                    fetchProductDetails(false);
                  },
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 6, 16, 0),
                    child: Image.asset(
                      "assets/ask_price.png",
                      height: 30.0,
                    ),
                  ),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(8, 4, 8, 0),
                child: Text(
                  widget.sellerName ?? "",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                      color: MyTheme.font_grey,
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: FontWeight.w400),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8, 4, 8, 6),
                child: Text(
                  widget.sellerAddress ?? "",
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                      color: MyTheme.font_grey,
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(
                height: 3.0,
              ),
              InkWell(
                onTap: () {
                  onPressSendInquiry(context, widget.name, widget.id);
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.0),
                    color: MyTheme.accent_color,
                    boxShadow: [
                      BoxShadow(
                        color: MyTheme.accent_color_shadow,
                        blurRadius: 20,
                        spreadRadius: 0.0,
                        offset:
                            Offset(0.0, 10.0), // shadow direction: bottom right
                      )
                    ],
                  ),
                  height: 30.0,
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!
                          .product_details_screen_button_add_to_cart,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 5.0,
              ),
              InkWell(
                onTap: () {
                  fetchProductDetails(false);
                },
                child: Container(
                  height: 30.0,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.0),
                    color: MyTheme.golden,
                    boxShadow: [
                      BoxShadow(
                        color: MyTheme.golden_shadow,
                        blurRadius: 20,
                        spreadRadius: 0.0,
                        offset:
                            Offset(0.0, 10.0), // shadow direction: bottom right
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!
                          .product_details_screen_button_buy_now,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ),
            ]),
      ),
    );
  }

  onPressSendInquiry(context, String productName, int productId) {
    if (!is_logged_in.$) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
      return;
    }
    fetchProductDetails(true);
  }

  onPressContactSeller(context, DetailedProduct product) {
    Navigator.push(context, CupertinoPageRoute(builder: (context) {
      return ChatView(
        peerId: product.seller_id.toString(),
        name: product.shop_name ?? '',
        peerAvatar: product.shop_logo ?? '',
        productName: product.name ?? '',
      );
    }));
  }

  fetchProductDetails(bool isSendInquiry) async {
    if (is_logged_in.$) {
      showProgressDialog();
      ProductDetailsResponse productDetailsResponse =
          await ProductRepository().getProductDetails(id: widget.id);
      hideProgressDialog();
      if (productDetailsResponse != null &&
          productDetailsResponse.detailed_products != null &&
          productDetailsResponse.detailed_products.length > 0) {
        if (isSendInquiry) {
          debugPrint(
              "SubCategoryId : ${productDetailsResponse.detailed_products.first.subCategoryId}");
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SendInquiry(
                  subcategoryId: productDetailsResponse
                          .detailed_products.first.subCategoryId ??
                      '',
                  productName:
                      productDetailsResponse.detailed_products.first.name ?? '',
                  productId:
                      productDetailsResponse.detailed_products.first.id ?? 0),
            ),
          );
        } else {
          onPressContactSeller(
              context, productDetailsResponse.detailed_products.first);
        }
      } else {
        showRedToast("failed to get product details", context);
      }
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
    }
  }
}
