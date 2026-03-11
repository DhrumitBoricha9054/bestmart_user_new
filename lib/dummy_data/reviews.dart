class AReview {
  String? name;
  String? image;
  String? text;
  String date;
  double? rating;

  AReview(
      {this.name,
      this.image,
      this.text,
      this.date = "21-01-2021",
      this.rating});
}

String existing_review = "It was a very good product";
double existing_rating = 2.0;
