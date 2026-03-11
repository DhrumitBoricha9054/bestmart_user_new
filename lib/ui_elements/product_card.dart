import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/product_details.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../data_model/product_details_response.dart';
import '../helpers/common_utils.dart';
import '../helpers/shared_value_helper.dart';
import '../repositories/product_repository.dart';
import '../screens/chat_view.dart';
import '../screens/login.dart';
import '../screens/send_inquiry.dart';

class ProductCard extends StatefulWidget {
  int id;
  String? image;
  String? name;
  String? main_price;
  String? stroked_price;
  String? seller;
  String? sellerAdd;
  bool has_discount;
  var discount;
  String? isAskPrice;
  String? shopDistance;

  ProductCard({
    Key? key,
    required this.id,
    this.image,
    this.name,
    this.main_price,
    this.stroked_price,
    required this.has_discount,
    this.discount,
    this.seller,
    this.sellerAdd,
    this.isAskPrice,
    this.shopDistance
  }) : super(key: key);

  @override
  _ProductCardState createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    //print((MediaQuery.of(context).size.width - 48 ) / 2);
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return ProductDetails(
            id: widget.id,
          );
        }));
      },
      child: Container(
        decoration: BoxDecorations.buildBoxDecoration_1().copyWith(),
        child: Stack(
          children: [
            Column(children: <Widget>[
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  width: double.infinity,
                  //height: 158,
                  child: ClipRRect(
                    clipBehavior: Clip.hardEdge,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(6),
                      bottom: Radius.zero,
                    ),
                    child: FadeInImage.assetNetwork(
                      placeholder: 'assets/placeholder.png',
                      image: widget.image ?? '',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              widget.name ?? '',
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                  color: MyTheme.font_grey,
                                  fontSize: 14,
                                  height: 1.2,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                          SizedBox(width: 10,),
                          Text(
                            widget.shopDistance ?? '',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(
                                color: MyTheme.font_grey,
                                fontSize: 14,
                                height: 1.2,
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                    widget.has_discount
                        ? Padding(
                            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                            child: Text(
                              widget.stroked_price ?? '',
                              textAlign: TextAlign.left,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: MyTheme.medium_grey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                          )
                        : Container(
                            height: 1.0,
                          ),
                    if (widget.isAskPrice == null || widget.isAskPrice != "1")
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 5, 16, 6),
                        child: Text(
                          widget.main_price ?? '',
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              color: MyTheme.accent_color,
                              fontSize: 16,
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
                      padding: EdgeInsets.fromLTRB(16, 6, 16, 0),
                      child: Text(
                        "${AppLocalizations.of(context)?.seller_colon} ${widget.seller}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          color: MyTheme.dark_font_grey,
                          fontSize: 14,
                          height: 1.2,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(
                        "${widget.sellerAdd}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: TextStyle(
                          color: MyTheme.blue_grey,
                          fontSize: 14,
                          height: 1.2,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  onPressSendInquiry(context, widget.name ?? '', widget.id);
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 10.0),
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
                  margin: EdgeInsets.symmetric(horizontal: 10.0),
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
              SizedBox(
                height: 10.0,
              ),
            ]),
            Visibility(
              visible: widget.has_discount,
              child: Positioned.fill(
                child: Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xffe62e04),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(6.0),
                        bottomLeft: Radius.circular(6.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x14000000),
                          offset: Offset(-1, 1),
                          blurRadius: 1,
                        ),
                      ],
                    ),
                    child: Text(
                      widget.discount ?? "",
                      style: TextStyle(
                        fontSize: 10,
                        color: const Color(0xffffffff),
                        fontWeight: FontWeight.w700,
                        height: 1.8,
                      ),
                      textHeightBehavior:
                          TextHeightBehavior(applyHeightToFirstAscent: false),
                      softWrap: false,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
              return  SendInquiry(
                  subcategoryId: productDetailsResponse
                          .detailed_products.first.subCategoryId ??
                      '',
                  productName:
                      productDetailsResponse.detailed_products.first.name ?? '',
                  productId:
                      productDetailsResponse.detailed_products.first.id ?? 0);}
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
