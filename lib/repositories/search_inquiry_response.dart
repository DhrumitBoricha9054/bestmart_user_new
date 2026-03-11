import 'dart:convert';

List<SearchInquirySuggestionResponse> searchInquirySuggestionResponseFromJson(String str) =>
    List<SearchInquirySuggestionResponse>.from(
        json.decode(str).map((x) => SearchInquirySuggestionResponse.fromJson(x)));

String searchInquirySuggestionResponseToJson(List<SearchInquirySuggestionResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchInquirySuggestionResponse {
  SearchInquirySuggestionResponse({
    this.id,
    this.query,
    this.count,
    this.type,
    this.type_string,
    this.sub_category,
    this.subCategoryId,
  });

  int? id;
  String? query;
  int? count;
  String? type;
  String? type_string;
  String? sub_category;
  String? subCategoryId;

  factory SearchInquirySuggestionResponse.fromJson(Map<String, dynamic> json) =>
      SearchInquirySuggestionResponse(
        id: json["id"],
        query: json["query"],
        count: json["count"],
        type: json["type"],
        type_string: json["type_string"],
        sub_category: json["sub_category"],
        subCategoryId: json["subCategoryId"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "query": query,
    "count": count,
    "type": type,
    "type_string": type_string,
    "sub_category": sub_category,
    "subCategoryId": subCategoryId,
  };
}