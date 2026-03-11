// To parse this JSON data, do
//     final videoResponse = videoResponseFromJson(jsonString);
import 'dart:convert';

VideoResponse videoResponseFromJson(String str) =>
    VideoResponse.fromJson(json.decode(str));

String videoResponseToJson(VideoResponse data) =>
    json.encode(data.toJson());

class VideoResponse {
  VideoResponse({
    required this.data,
    this.meta,
    this.success,
    this.status,
  });

  List<Video> data;
  Meta? meta;
  bool? success;
  int? status;

  factory VideoResponse.fromJson(Map<String, dynamic> json) => VideoResponse(
        data: List<Video>.from(json["data"].map((x) => Video.fromJson(x))),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        success: json["success"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "meta": meta == null ? null : meta?.toJson(),
        "success": success,
        "status": status,
      };
}

class Video {
  Video({
    required this.id,
    this.title,
    this.description,
    required this.videoUrl,
    this.thumbnailUrl,
    required this.views,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    this.shareUrl,
    this.shareToken,
    this.uploadedBy,
    this.username,
    this.createdAt,
    this.updatedAt,
  });

  int id;
  String? title;
  String? description;
  String videoUrl;
  String? thumbnailUrl;
  int views;
  int likesCount;
  int commentsCount;
  bool isLiked;
  String? shareUrl;
  String? shareToken;
  int? uploadedBy;
  String? username;
  String? createdAt;
  String? updatedAt;

  factory Video.fromJson(Map<String, dynamic> json) => Video(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        videoUrl: json["video_url"] ?? json["videoUrl"] ?? "",
        thumbnailUrl: json["thumbnail_url"] ?? json["thumbnailUrl"],
        views: json["views"] ?? 0,
        likesCount: json["likes_count"] ?? json["likesCount"] ?? 0,
        commentsCount: json["comments_count"] ?? json["commentsCount"] ?? 0,
        isLiked: json["is_liked"] ?? json["isLiked"] ?? false,
        shareUrl: json["share_url"] ?? json["shareUrl"],
        shareToken: json["share_token"] ?? json["shareToken"],
        uploadedBy: json["uploaded_by"] ?? json["uploadedBy"],
        username: json["username"],
        createdAt: json["created_at"] ?? json["createdAt"],
        updatedAt: json["updated_at"] ?? json["updatedAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "video_url": videoUrl,
        "thumbnail_url": thumbnailUrl,
        "views": views,
        "likes_count": likesCount,
        "comments_count": commentsCount,
        "is_liked": isLiked,
        "share_url": shareUrl,
        "share_token": shareToken,
        "uploaded_by": uploadedBy,
        "username": username,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class Meta {
  Meta({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });

  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        perPage: json["per_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "last_page": lastPage,
        "per_page": perPage,
        "total": total,
      };
}

// Like Response Model
LikeResponse likeResponseFromJson(String str) =>
    LikeResponse.fromJson(json.decode(str));

String likeResponseToJson(LikeResponse data) =>
    json.encode(data.toJson());

class LikeResponse {
  LikeResponse({
    required this.success,
    required this.action,
    required this.likesCount,
    required this.isLiked,
  });

  bool success;
  String action; // 'liked' or 'unliked'
  int likesCount;
  bool isLiked;

  factory LikeResponse.fromJson(Map<String, dynamic> json) => LikeResponse(
        success: json["success"] ?? false,
        action: json["action"] ?? "",
        likesCount: json["likes_count"] ?? json["likesCount"] ?? 0,
        isLiked: json["is_liked"] ?? json["isLiked"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "action": action,
        "likes_count": likesCount,
        "is_liked": isLiked,
      };
}

// Comment Response Model
CommentResponse commentResponseFromJson(String str) =>
    CommentResponse.fromJson(json.decode(str));

String commentResponseToJson(CommentResponse data) =>
    json.encode(data.toJson());

class CommentResponse {
  CommentResponse({
    required this.data,
    this.meta,
    this.success,
  });

  List<Comment> data;
  Meta? meta;
  bool? success;

  factory CommentResponse.fromJson(Map<String, dynamic> json) =>
      CommentResponse(
        data: List<Comment>.from(
            json["data"].map((x) => Comment.fromJson(x))),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "meta": meta == null ? null : meta?.toJson(),
        "success": success,
      };
}

class Comment {
  Comment({
    required this.id,
    required this.videoId,
    required this.userIdentifier,
    required this.username,
    required this.comment,
    this.createdAt,
  });

  int id;
  int videoId;
  String userIdentifier;
  String username;
  String comment;
  String? createdAt;

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        id: json["id"],
        videoId: json["video_id"] ?? json["videoId"],
        userIdentifier:
            json["user_identifier"] ?? json["userIdentifier"] ?? "",
        username: json["username"] ?? "Anonymous",
        comment: json["comment"] ?? "",
        createdAt: json["created_at"] ?? json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "video_id": videoId,
        "user_identifier": userIdentifier,
        "username": username,
        "comment": comment,
        "created_at": createdAt,
      };
}

// Share Response Model
ShareResponse shareResponseFromJson(String str) =>
    ShareResponse.fromJson(json.decode(str));

String shareResponseToJson(ShareResponse data) =>
    json.encode(data.toJson());

class ShareResponse {
  ShareResponse({
    required this.success,
    required this.shareUrl,
    required this.token,
  });

  bool success;
  String shareUrl;
  String token;

  factory ShareResponse.fromJson(Map<String, dynamic> json) => ShareResponse(
        success: json["success"] ?? false,
        shareUrl: json["share_url"] ?? json["shareUrl"] ?? "",
        token: json["token"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "share_url": shareUrl,
        "token": token,
      };
}

