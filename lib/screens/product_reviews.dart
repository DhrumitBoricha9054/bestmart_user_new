import 'dart:async';
import 'dart:ui';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/review_repositories.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:toast/toast.dart';

class ProductReviews extends StatefulWidget {
  final int id;
  final bool isShopReview; // true for shop reviews, false for product reviews

  ProductReviews({Key? key, required this.id, this.isShopReview = false})
      : super(key: key);

  @override
  _ProductReviewsState createState() => _ProductReviewsState();
}

class _ProductReviewsState extends State<ProductReviews> {
  final TextEditingController _myReviewTextController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  double _myRating = 0.0;
  int reviewId = 0;

  List<dynamic> _reviewList = [];
  bool _isInitial = true;
  bool _isEditMode = false;
  bool _hasSubmittedReview =
      false; // Check if the user has already submitted a review
  int _page = 1;
  int _totalData = 0;
  bool _showLoadingContainer = false;

  bool _isReviewSubmitting = false;

  @override
  void initState() {
    super.initState();
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    print("product id :- ${widget.id}");
    fetchData();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        setState(() {
          _page++;
        });
        _showLoadingContainer = true;
        fetchData();
      }
    });
  }

  fetchData() async {
    var reviewResponse = await ReviewRepository().getReviewResponse(
      widget.id,
      page: _page,
      shop_id: widget.isShopReview ? widget.id : null,
    );
    _reviewList.addAll(reviewResponse.reviews);

    // Check if the user has already submitted a review
    _hasSubmittedReview =
        _reviewList.any((review) => review.user_id == user_id.$);

    _isInitial = false;
    _totalData = reviewResponse.meta.total;
    _showLoadingContainer = false;
    setState(() {});
  }

  reset() {
    _reviewList.clear();
    _isInitial = true;
    _totalData = 0;
    _page = 1;
    _showLoadingContainer = false;
    _myRating = 0.0;
    _myReviewTextController.text = "";
    _isEditMode = false;
    _hasSubmittedReview = false;
    setState(() {});
  }

  Future<void> _onRefresh() async {
    reset();
    fetchData();
  }

  onTapReviewSubmit(context) async {
    if (is_logged_in.$ == false) {
      ToastComponent.showDialog("You need to login to give a review",
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    }

    var myReviewText = _myReviewTextController.text.toString();

    if (myReviewText == "") {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!
              .product_reviews_screen_review_empty_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (_myRating < 1.0) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.product_reviews_screen_star_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    setState(() {
      _isReviewSubmitting = true;
    });

    var reviewSubmitResponse = await ReviewRepository().getReviewSubmitResponse(
      _myRating.toInt(),
      myReviewText,
      product_id: widget.isShopReview ? null : widget.id,
      shop_id: widget.isShopReview ? widget.id : null,
    );

    setState(() {
      _isReviewSubmitting = false;
    });

    if (reviewSubmitResponse.result == false) {
      ToastComponent.showDialog(reviewSubmitResponse.message,
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    }

    ToastComponent.showDialog(reviewSubmitResponse.message,
        gravity: Toast.center, duration: Toast.lengthLong);

    reset();
    fetchData();
  }

  // onTapReviewSubmit(context) async {
  //   if (is_logged_in.$ == false) {
  //     ToastComponent.showDialog("You need to login to give a review",
  //         gravity: Toast.center, duration: Toast.lengthLong);
  //     return;
  //   }
  //
  //   //return;
  //   var myReviewText = _myReviewTextController.text.toString();
  //   //print(chatText);
  //   if (myReviewText == "") {
  //     ToastComponent.showDialog(
  //         AppLocalizations.of(context)!
  //             .product_reviews_screen_review_empty_warning,
  //         gravity: Toast.center,
  //         duration: Toast.lengthLong);
  //     return;
  //   } else if (_myRating < 1.0) {
  //     ToastComponent.showDialog(
  //         AppLocalizations.of(context)!.product_reviews_screen_star_warning,
  //         gravity: Toast.center,
  //         duration: Toast.lengthLong);
  //     return;
  //   }
  //
  //   var reviewSubmitResponse = await ReviewRepository()
  //       .getReviewSubmitResponse(widget.id, _myRating.toInt(), myReviewText);
  //
  //   // var reviewEditResponse = await ReviewRepository().editReview(
  //   //     id: widget.id, rating: _my_rating.toInt(), comment: myReviewText);
  //
  //   if (reviewSubmitResponse.result == false) {
  //     ToastComponent.showDialog(reviewSubmitResponse.message,
  //         gravity: Toast.center, duration: Toast.lengthLong);
  //     return;
  //   }
  //
  //   ToastComponent.showDialog(reviewSubmitResponse.message,
  //       gravity: Toast.center, duration: Toast.lengthLong);
  //
  //   reset();
  //   fetchData();
  // }

  void onTapDeleteReview(BuildContext context, int reviewId) async {
    bool confirm = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Review"),
        content: Text("Are you sure you want to delete this review?"),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          TextButton(
            child: Text("Delete"),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );

    if (!confirm) return;

    var response = await ReviewRepository().deleteReview(id: reviewId);

    if (response != null && response["result"] == true) {
      ToastComponent.showDialog(
        response["message"] ?? "Review deleted successfully",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      reset();
      fetchData();
    } else {
      ToastComponent.showDialog(
        response?["message"] ?? "Failed to delete review",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
    }
  }

  void onTapUpdateReview(BuildContext context, int reviewId) async {
    // Check if the user is logged in
    if (!is_logged_in.$) {
      ToastComponent.showDialog(
        "You need to login to update a review",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    // Retrieve the review text from the text controller
    var myReviewText = _myReviewTextController.text.toString();

    // Validate the review text and rating
    if (myReviewText.isEmpty) {
      ToastComponent.showDialog(
        AppLocalizations.of(context)!
            .product_reviews_screen_review_empty_warning,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    } else if (_myRating < 1.0) {
      ToastComponent.showDialog(
        AppLocalizations.of(context)!.product_reviews_screen_star_warning,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    // Call the repository method to update the review
    var reviewEditResponse = await ReviewRepository().editReview(
      id: reviewId, // Replace with the actual review ID you want to update
      rating: _myRating.toInt(),
      comment: myReviewText,
    );

    // Check the result of the update operation
    if (reviewEditResponse != null && reviewEditResponse.result == true) {
      // If successful, show success message
      ToastComponent.showDialog(
        reviewEditResponse.message ?? "Review updated successfully",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );

      // Reset and fetch updated data
      reset();
      fetchData();
    } else {
      // If failed, show error message
      ToastComponent.showDialog(
        reviewEditResponse?.message ?? "Failed to update review",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: buildAppBar(context),
          body: Stack(
            children: [
              RefreshIndicator(
                color: MyTheme.accent_color,
                backgroundColor: Colors.white,
                onRefresh: _onRefresh,
                displacement: 0,
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics()),
                  slivers: [
                    SliverList(
                      delegate: SliverChildListDelegate([
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: buildProductReviewsList(),
                        ),
                        Container(
                          height: 120,
                        )
                      ]),
                    )
                  ],
                ),
              ),
              (_isEditMode || !_hasSubmittedReview)
                  ? Align(
                      alignment: Alignment.bottomCenter,
                      child: buildBottomBar(context),
                    )
                  : SizedBox(),
              Align(
                  alignment: Alignment.bottomCenter,
                  child: buildLoadingContainer()),
            ],
          )),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.dark_grey),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Text(
        AppLocalizations.of(context)!.product_reviews_screen_reviews,
        style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  Widget buildProductReviewsList() {
    if (_isInitial && _reviewList.isEmpty) {
      return SingleChildScrollView(
          child: ShimmerHelper()
              .buildListShimmer(item_count: 10, item_height: 75.0));
    } else if (_reviewList.isNotEmpty) {
      return SingleChildScrollView(
        child: ListView.builder(
          itemCount: _reviewList.length,
          scrollDirection: Axis.vertical,
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 0.0),
              child: buildProductReviewsItem(index),
            );
          },
        ),
      );
    } else if (_totalData == 0) {
      return Container(
        height: 300,
        child: Center(
            child: Text(AppLocalizations.of(context)!
                .product_reviews_screen_no_reviews_yet)),
      );
    } else {
      return Container(); // should never be happening
    }
  }

  Widget buildProductReviewsItem(int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.start, children: <Widget>[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                    color: Color.fromRGBO(112, 112, 112, .3), width: 1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: FadeInImage.assetNetwork(
                  placeholder: 'assets/placeholder.png',
                  image: _reviewList[index].avatar,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                Container(
                  width: 154,
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        // Text(_totalData.toString()),
                        Text(
                          _reviewList[index].user_name,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              color: MyTheme.font_grey,
                              fontSize: 13,
                              height: 1.6,
                              fontWeight: FontWeight.w600),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            _reviewList[index].time,
                            style: TextStyle(color: MyTheme.medium_grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Padding(
                padding:
                    const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 16.0),
                child: Container(
                  child: RatingBar(
                    itemSize: 14,
                    ignoreGestures: true,
                    initialRating: _reviewList[index].rating.toDouble(),
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    ratingWidget: RatingWidget(
                      full: Icon(Icons.star, color: Colors.amber),
                      half: Icon(Icons.star_half, color: Colors.amber),
                      empty: Icon(Icons.star_border, color: Colors.amber),
                    ),
                    itemPadding: EdgeInsets.symmetric(horizontal: 0.0),
                    onRatingUpdate: (rating) {
                      print(rating);
                    },
                  ),
                )),
            _reviewList[index].user_id == user_id.$
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _isEditMode = true;
                        _myReviewTextController.text =
                            _reviewList[index].comment;
                        _myRating = _reviewList[index].rating.toDouble();
                        reviewId = _reviewList[index].id;
                      });
                    },
                    icon: Icon(Icons.edit),
                  )
                : SizedBox(), // Hide edit icon for others

            // IconButton(
            //   onPressed: () {
            //     setState(() {
            //       _isEditMode = true;
            //       _myReviewTextController.text = _reviewList[index].comment;
            //       _myRating = _reviewList[index].rating.toDouble();
            //       reviewId = _reviewList[index].id;
            //     });
            //   },
            //   icon: Icon(Icons.edit),
            // )
          ]),
          Padding(
            padding: const EdgeInsets.only(left: 56.0),
            child: buildExpandableDescription(index),
          )
        ],
      ),
    );
  }

  Widget buildExpandableDescription(int index) {
    return ExpandableNotifier(
        child: ScrollOnExpand(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expandable(
            collapsed: Container(
                height: _reviewList[index].comment.length > 100 ? 32 : 16,
                child: Text(_reviewList[index].comment,
                    style: TextStyle(color: MyTheme.font_grey))),
            expanded: Container(
                child: Text(_reviewList[index].comment,
                    style: TextStyle(color: MyTheme.font_grey))),
          ),
          _reviewList[index].comment.length > 100
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    Builder(
                      builder: (context) {
                        var controller = ExpandableController.of(context);
                        return TextButton(
                          child: Text(
                            controller?.expanded == true
                                ? AppLocalizations.of(context)!.common_view_more
                                : AppLocalizations.of(context)!
                                    .common_show_less,
                            style: TextStyle(
                                color: MyTheme.font_grey, fontSize: 11),
                          ),
                          onPressed: () {
                            controller?.toggle();
                          },
                        );
                      },
                    ),
                  ],
                )
              : Container(),
        ],
      ),
    ));
  }

  Container buildLoadingContainer() {
    return Container(
      height: _showLoadingContainer ? 36 : 0,
      width: double.infinity,
      color: Colors.white,
      child: Center(
        child: Text(_totalData == _reviewList.length
            ? AppLocalizations.of(context)!
                .product_reviews_screen_no_more_reviews
            : AppLocalizations.of(context)!
                .product_reviews_screen_loading_more_reviews),
      ),
    );
  }

  Widget buildBottomBar(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: Container(
          decoration: BoxDecoration(color: Colors.white54.withOpacity(0.6)),
          height: 120,
          child: Padding(
            padding: const EdgeInsets.only(
                top: 8.0, bottom: 8.0, left: 16.0, right: 16.0),
            child: buildGiveReviewSection(context),
          ),
        ),
      ),
    );
  }

  Widget buildGiveReviewSection(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          child: RatingBar.builder(
            itemSize: 20.0,
            initialRating: _myRating,
            minRating: 1,
            direction: Axis.horizontal,
            allowHalfRating: false,
            itemCount: 5,
            glowColor: Colors.amber,
            itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
            itemBuilder: (context, _) {
              return Icon(Icons.star, color: Colors.amber);
            },
            onRatingUpdate: (rating) {
              setState(() {
                _myRating = rating;
              });
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              height: 40,
              width: (MediaQuery.of(context).size.width - 32) * (4 / 5),
              child: TextField(
                autofocus: false,
                maxLines: null,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(125),
                ],
                controller: _myReviewTextController,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Color.fromRGBO(251, 251, 251, 1),
                    hintText: AppLocalizations.of(context)!
                        .product_reviews_screen_type_your_review_here,
                    hintStyle: TextStyle(
                        fontSize: 14.0, color: MyTheme.textfield_grey),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: MyTheme.textfield_grey, width: 0.5),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(35.0),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: MyTheme.medium_grey, width: 0.5),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(35.0),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.0)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  _isEditMode
                      ? onTapUpdateReview(context, reviewId)
                      : onTapReviewSubmit(context);
                },
                child: Container(
                  width: 40,
                  height: 40,
                  margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
                  decoration: BoxDecoration(
                    color: MyTheme.accent_color,
                    borderRadius: BorderRadius.circular(35),
                    border: Border.all(
                        color: Color.fromRGBO(112, 112, 112, .3), width: 1),
                  ),
                  child: Center(
                    child: _isReviewSubmitting
                        ? SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.0,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 16,
                          ),

                    // child: Icon(
                    //   Icons.send,
                    //   color: Colors.white,
                    //   size: 16,
                    // ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
