import 'package:active_ecommerce_flutter/screens/product_details.dart';
import 'package:active_ecommerce_flutter/screens/send_inquiry.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../custom/box_decorations.dart';
import '../data_model/best_seller_master.dart';
import '../data_model/get_search_details.dart';
import '../data_model/product_details_response.dart';
import '../data_model/product_mini_response.dart';
import '../helpers/common_utils.dart';
import '../helpers/shared_value_helper.dart';
import '../my_theme.dart';
import '../repositories/product_repository.dart';
import 'chat_view.dart';
import '../../l10n/app_localizations.dart';import 'login.dart';
import 'new_seller_details/new_seller_details.dart';

class SellerCard extends StatefulWidget {
  BestSellerDetails bestSellerDetails;

  SellerCard({Key? key, required this.bestSellerDetails}) : super(key: key);

  @override
  _ShopSquareCardState createState() => _ShopSquareCardState();
}

class _ShopSquareCardState extends State<SellerCard> with SingleTickerProviderStateMixin{
  late BestSellerDetails bestSellerDetails;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    bestSellerDetails = widget.bestSellerDetails;
    _controller = AnimationController(
      duration: Duration(seconds: 10),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(
      begin: 1.0,
      end: -1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return getListItem();
  }

  Widget getListItem() {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return NewSellerDetails(
            bestSellerDetails: bestSellerDetails,
          );
        }));
      },
      child: Container(
        width: 200,
        decoration: BoxDecorations.buildBoxDecoration_1(),
        child: Column(
          children: [
            Stack(
              children: [
                Column(
                  children: [
                    if (bestSellerDetails.todayOffer != null &&
                        bestSellerDetails.todayOffer!.isNotEmpty)
                      Container(
                        height: 25,
                        decoration: BoxDecoration(
                          color: Colors.green.shade900,
                          borderRadius: BorderRadius.only(topRight: Radius.circular(6),topLeft: Radius.circular(6)),
                        ),
                        child: Stack(
                          children: [
                            AnimatedBuilder(
                              animation: _animation,
                              builder: (context, child) {
                                return Positioned(
                                  left: MediaQuery.of(context).size.width * _animation.value,
                                  top: 3,
                                  child: Text(
                                    bestSellerDetails.todayOffer ?? 'Special offer',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500,color: Colors.white),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                width: 100.0,
                                height: 80,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(16), bottom: Radius.zero),
                                    child: FadeInImage.assetNetwork(
                                      placeholder: 'assets/placeholder.png',
                                      image: bestSellerDetails.shopLogo ?? '',
                                      fit: BoxFit.contain,
                                    ))),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5.0, top: 5.0),
                              child: InkWell(
                                onTap: () async {
                                  final call =
                                      Uri.parse('tel:${bestSellerDetails.phone}');
                                  if (await canLaunchUrl(call)) {
                                    launchUrl(call);
                                  } else {
                                    throw 'Could not launch $call';
                                  }
                                },
                                child: Container(
                                  height: 26.0,
                                  margin: EdgeInsets.symmetric(horizontal: 2.0),
                                  padding: EdgeInsets.symmetric(horizontal: 18.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0),
                                    color: Colors.green.shade900,
                                  ),
                                  child: Center(
                                    child: Text(
                                      AppLocalizations.of(context)!.call_now,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Flexible(
                            child: Container(
                          margin: EdgeInsets.only(left: 5.0),
                          padding: EdgeInsets.only(left: 10.0, top: 5.0, bottom: 5.0),
                          decoration: BoxDecoration(
                              border: Border(
                                  left: BorderSide(
                                      color: Colors.grey.shade200, width: 1.0))),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                      flex: 6,
                                      child: Text(
                                        bestSellerDetails.shopName ?? '',
                                        textAlign: TextAlign.left,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: TextStyle(
                                            color: MyTheme.dark_font_grey,
                                            fontSize: 13,
                                            height: 1.6,
                                            fontWeight: FontWeight.bold),
                                      )),
                                  Spacer(),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 16.0,
                                        color: MyTheme.grey_153,
                                      ),
                                      SizedBox(
                                        width: 2.0,
                                      ),
                                      Text(
                                        bestSellerDetails.shopDistance ?? '',
                                        style: TextStyle(color: MyTheme.grey_153),
                                      ),
                                      SizedBox(
                                        width: 10.0,
                                      )
                                    ],
                                  )
                                ],
                              ),
                              if (widget.bestSellerDetails.subcategoryNameList !=
                                      null &&
                                  widget.bestSellerDetails.subcategoryNameList.length >
                                      0) ...[
                                SizedBox(
                                  height: 2.0,
                                ),
                                Text(
                                  widget.bestSellerDetails.subcategoryNameList.first,
                                  style: TextStyle(
                                      color: MyTheme.default_keyword_color,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                              SizedBox(
                                height: 5.0,
                              ),
                              RatingBar(
                                  ignoreGestures: true,
                                  initialRating:
                                      double.parse(bestSellerDetails.shopRating ?? ''),
                                  maxRating: 5,
                                  direction: Axis.horizontal,
                                  itemSize: 15.0,
                                  itemCount: 5,
                                  ratingWidget: RatingWidget(
                                    full: Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    half: Icon(Icons.star_half),
                                    empty: Icon(Icons.star,
                                        color: Color.fromRGBO(224, 224, 225, 1)),
                                  ),
                                  onRatingUpdate: (newValue) {}),
                              Text(
                                bestSellerDetails.shopAddress ?? '',
                                textAlign: TextAlign.left,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: TextStyle(
                                    color: MyTheme.grey_153,
                                    fontSize: 12,
                                    height: 1.6,
                                    fontWeight: FontWeight.normal),
                              ),
                              SizedBox(
                                height: 10.0,
                              ),
                              Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        if (bestSellerDetails
                                            .subCategoryIdList.isNotEmpty) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => SendInquiry(
                                                subcategoryId: bestSellerDetails
                                                    .subCategoryIdList.first
                                                    .toString(),
                                                productName: bestSellerDetails
                                                    .subcategoryNameList.first,
                                                sellerId:
                                                    bestSellerDetails.id.toString(),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      child: Container(
                                        margin: EdgeInsets.symmetric(horizontal: 2.0),
                                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5.0),
                                          color: bestSellerDetails
                                                  .subCategoryIdList.isEmpty
                                              ? MyTheme.medium_grey
                                              : MyTheme.accent_color,
                                          boxShadow: [
                                            BoxShadow(
                                              color: MyTheme.accent_color_shadow,
                                              blurRadius: 20,
                                              spreadRadius: 0.0,
                                              offset: Offset(0.0,
                                                  10.0), // shadow direction: bottom right
                                            )
                                          ],
                                        ),
                                        height: 30.0,
                                        child: Center(
                                          child: Text(
                                            AppLocalizations.of(context)!
                                                .product_details_screen_button_add_to_cart,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        onPressContactSeller(
                                            context, bestSellerDetails);
                                      },
                                      child: Container(
                                        height: 30.0,
                                        margin: EdgeInsets.symmetric(horizontal: 2.0),
                                        padding: EdgeInsets.symmetric(horizontal: 10.0),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5.0),
                                          color: MyTheme.golden,
                                          boxShadow: [
                                            BoxShadow(
                                              color: MyTheme.golden_shadow,
                                              blurRadius: 20,
                                              spreadRadius: 0.0,
                                              offset: Offset(0.0,
                                                  10.0), // shadow direction: bottom right
                                            )
                                          ],
                                        ),
                                        child: Center(
                                          child: Text(
                                            AppLocalizations.of(context)!
                                                .product_details_screen_button_buy_now,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  // Expanded(
                                  //   child: Container(
                                  //       height: 20,
                                  //       margin: EdgeInsets.only(bottom: 4.0),
                                  //       padding: EdgeInsets.symmetric(horizontal: 3.0),
                                  //       alignment: Alignment.center,
                                  //       decoration: BoxDecoration(
                                  //           border: Border.all(color: Colors.amber),
                                  //           color: MyTheme.amber,
                                  //           borderRadius: BorderRadius.circular(6)),
                                  //       child: Text(
                                  //         "Visit Store",
                                  //         maxLines: 1,
                                  //         overflow: TextOverflow.ellipsis,
                                  //         style: TextStyle(
                                  //             fontSize: 10,
                                  //             color: Colors.amber.shade700,
                                  //             fontWeight: FontWeight.w500),
                                  //       )),
                                  // ),
                                  // SizedBox(width: 6),
                                ],
                              ),
                              SizedBox(
                                height: 10.0,
                              ),
                            ],
                          ),
                        ))
                      ],
                    ),
                  ],
                ),
                if (bestSellerDetails.todayOffer != null &&
                    bestSellerDetails.todayOffer!.isNotEmpty)
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      height: 50.0,
                      width: 50.0,
                      // padding: EdgeInsets.only(top: 5.0, left: 5.0),
                      decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.only(topLeft: Radius.circular(6.0)),
                          image: DecorationImage(
                              image: AssetImage("assets/img_offer.png"))),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  onPressContactSeller(context, BestSellerDetails bestSellerDetails) {
    Navigator.push(context, CupertinoPageRoute(builder: (context) {
      return ChatView(
        peerId: bestSellerDetails.id.toString(),
        name: bestSellerDetails.shopName ?? '',
        peerAvatar: bestSellerDetails.shopLogo ?? '',
        productName: (bestSellerDetails.subcategoryNameList != null &&
                bestSellerDetails.subcategoryNameList.isNotEmpty)
            ? bestSellerDetails.subcategoryNameList.first
            : "",
      );
    }));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class FitterSearchCard extends StatefulWidget {
  final GetProduct product;

  FitterSearchCard({super.key, required this.product});

  @override
  State<FitterSearchCard> createState() => _FitterSearchCardState();
}

class _FitterSearchCardState extends State<FitterSearchCard> {
  late GetProduct product;

  @override
  void initState() {
    super.initState();
    product = widget.product;
  }

  @override
  Widget build(BuildContext context) {
    return getListItem();
  }

  Widget getListItem() {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return ProductDetails(id: product.id);
        }));
      },
      child: Container(
        decoration: BoxDecorations.buildBoxDecoration_1(),
        child: Stack(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                        width: 100.0,
                        height: 80,
                        child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(16), bottom: Radius.zero),
                            child: FadeInImage.assetNetwork(
                              placeholder: 'assets/placeholder.png',
                              image: product.image ?? '',
                              fit: BoxFit.contain,
                            ))),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5.0, top: 8.0),
                      child: InkWell(
                        onTap: () async {
                          final call = Uri.parse('tel:${product.sellerPhone}');
                          if (await canLaunchUrl(call)) {
                            launchUrl(call);
                          } else {
                            throw 'Could not launch $call';
                          }
                        },
                        child: Container(
                          height: 30.0,
                          margin: EdgeInsets.symmetric(horizontal: 2.0),
                          padding: EdgeInsets.symmetric(horizontal: 18.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.0),
                            color: Colors.green.shade900,
                          ),
                          child: Center(
                            child: Text(
                              AppLocalizations.of(context)!.call_now,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: Container(
                    margin: EdgeInsets.only(left: 5.0),
                    padding: EdgeInsets.only(left: 10.0, top: 5.0, bottom: 5.0),
                    decoration: BoxDecoration(
                        border: Border(
                            left: BorderSide(
                                color: Colors.grey.shade200, width: 1.0))),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                                flex: 6,
                                child: Text(
                                  product.query ?? '',
                                  textAlign: TextAlign.left,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: TextStyle(
                                      color: MyTheme.dark_font_grey,
                                      fontSize: 13,
                                      height: 1.6,
                                      fontWeight: FontWeight.bold),
                                )),
                            Spacer(),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_on_outlined,
                                  size: 16.0,
                                  color: MyTheme.grey_153,
                                ),
                                SizedBox(
                                  width: 2.0,
                                ),
                                Text(
                                  product.distance ?? '',
                                  style: TextStyle(color: MyTheme.grey_153),
                                ),
                                SizedBox(
                                  width: 10.0,
                                )
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 2.0,
                        ),
                        RatingBar(
                          ignoreGestures: true,
                          initialRating:
                          double.parse(product.rating.toString()),
                          maxRating: 5,
                          direction: Axis.horizontal,
                          itemSize: 15.0,
                          itemCount: 5,
                          ratingWidget: RatingWidget(
                            full: Icon(
                              Icons.star,
                              color: Colors.amber,
                            ),
                            half: Icon(Icons.star_half),
                            empty: Icon(Icons.star,
                                color: Color.fromRGBO(224, 224, 225, 1)),
                          ),
                          onRatingUpdate: (newValue) {},
                        ),
                        Text(
                          product.sellerAddress ?? '',
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(
                              color: MyTheme.grey_153,
                              fontSize: 12,
                              height: 1.6,
                              fontWeight: FontWeight.normal),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  onPressSendInquiry(context,
                                      product.query ?? '', product.id ?? 0);
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 2.0),
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 10.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0),
                                    color: MyTheme.accent_color,
                                    boxShadow: [
                                      BoxShadow(
                                        color: MyTheme.accent_color_shadow,
                                        blurRadius: 20,
                                        spreadRadius: 0.0,
                                        offset: Offset(0.0,
                                            10.0), // shadow direction: bottom right
                                      )
                                    ],
                                  ),
                                  height: 30.0,
                                  child: Center(
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .product_details_screen_button_add_to_cart,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 3,
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  fetchProductDetails(false);
                                },
                                child: Container(
                                  height: 30.0,
                                  margin: EdgeInsets.symmetric(horizontal: 2.0),
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 10.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0),
                                    color: MyTheme.golden,
                                    boxShadow: [
                                      BoxShadow(
                                        color: MyTheme.golden_shadow,
                                        blurRadius: 20,
                                        spreadRadius: 0.0,
                                        offset: Offset(0.0,
                                            10.0), // shadow direction: bottom right
                                      )
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .product_details_screen_button_buy_now,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.normal),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 6),
                          ],
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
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
      await ProductRepository().getProductDetails(id: product.id ?? 0);
      hideProgressDialog();
      if (productDetailsResponse != null &&
          productDetailsResponse.detailed_products != null &&
          productDetailsResponse.detailed_products.length > 0) {
        if (isSendInquiry) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) {
              return SendInquiry(
                  subcategoryId: productDetailsResponse
                      .detailed_products.first.subCategoryId ??
                      '',
                  productName:
                  productDetailsResponse.detailed_products.first.name ?? '',
                  productId:
                  productDetailsResponse.detailed_products.first.id ?? 0);
            }),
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

