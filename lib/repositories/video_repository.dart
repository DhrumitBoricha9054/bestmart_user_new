import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/video_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class VideoRepository {
  // Get device ID or user ID for X-User-Id header
  String _getUserId() {
    // Use user_id if logged in, otherwise generate/use device ID
    if (user_id.$ != null && user_id.$ != 0) {
      return user_id.$.toString();
    }
    // For device ID, you might want to use device_info_plus package
    // For now, using a simple approach - you can enhance this
    return "device_${user_id.$ ?? 'anonymous'}";
  }

  // Get All Videos (Feed List) - Paginated
  Future<VideoResponse> getVideos({int page = 1}) async {
    // Note: Based on Postman collection, this is at /api/videos (not /api/v2/videos)
    // Adjust the URL if your backend uses different path
    Uri url = Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos?page=$page");

    final response = await http.get(
      url,
      headers: {
        "X-User-Id": _getUserId(),
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (getVideos) : ${response.request?.url}');
    log('Response : ${response.body}');

    if (response.statusCode == 200) {
      return videoResponseFromJson(response.body);
    } else {
      throw Exception('Failed to load videos: ${response.statusCode}');
    }
  }

  // Get Single Video by ID
  Future<Video> getVideoById(int videoId) async {
    Uri url = Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos/$videoId");

    final response = await http.get(
      url,
      headers: {
        "X-User-Id": _getUserId(),
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (getVideoById) : ${response.request?.url}');
    log('Response : ${response.body}');

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return Video.fromJson(jsonData["data"] ?? jsonData);
    } else {
      throw Exception('Failed to load video: ${response.statusCode}');
    }
  }

  // Get Video by Share Token
  Future<Video> getVideoByShareToken(String shareToken) async {
    Uri url =
        Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos/share/$shareToken");

    final response = await http.get(
      url,
      headers: {
        "X-User-Id": _getUserId(),
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (getVideoByShareToken) : ${response.request?.url}');
    log('Response : ${response.body}');

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return Video.fromJson(jsonData["data"] ?? jsonData);
    } else {
      throw Exception('Failed to load video: ${response.statusCode}');
    }
  }

  // Like or Unlike Video
  Future<LikeResponse> likeVideo(int videoId) async {
    Uri url = Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos/$videoId/like");

    final response = await http.post(
      url,
      headers: {
        "X-User-Id": _getUserId(),
        "Accept": "application/json",
        "Content-Type": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (likeVideo) : ${response.request?.url}');
    log('Response : ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return likeResponseFromJson(response.body);
    } else {
      throw Exception('Failed to like video: ${response.statusCode}');
    }
  }

  // Get Comments for Video
  Future<CommentResponse> getComments(int videoId, {int page = 1}) async {
    Uri url = Uri.parse(
        "${AppConfig.RAW_BASE_URL}/api/videos/$videoId/comments?page=$page");

    final response = await http.get(
      url,
      headers: {
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (getComments) : ${response.request?.url}');
    log('Response : ${response.body}');

    if (response.statusCode == 200) {
      return commentResponseFromJson(response.body);
    } else {
      throw Exception('Failed to load comments: ${response.statusCode}');
    }
  }

  // Add Comment
  Future<Comment> addComment({
    required int videoId,
    required String comment,
    String? username,
  }) async {
    Uri url =
        Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos/$videoId/comments");

    final body = jsonEncode({
      "user_identifier": _getUserId(),
      "username": username ?? "Anonymous",
      "comment": comment,
    });

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
      body: body,
    );

    log('URL (addComment) : ${response.request?.url}');
    log('Body : $body');
    log('Response : ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonData = json.decode(response.body);
      return Comment.fromJson(jsonData["data"] ?? jsonData);
    } else {
      throw Exception('Failed to add comment: ${response.statusCode}');
    }
  }

  // Delete Comment
  Future<bool> deleteComment(int commentId) async {
    Uri url = Uri.parse("${AppConfig.RAW_BASE_URL}/api/comments/$commentId");

    final response = await http.delete(
      url,
      headers: {
        "X-User-Id": _getUserId(),
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
    );

    log('URL (deleteComment) : ${response.request?.url}');
    log('Response : ${response.body}');

    return response.statusCode == 200 || response.statusCode == 204;
  }

  // Generate Share Link
  Future<ShareResponse> shareVideo({
    required int videoId,
    required String platform,
  }) async {
    Uri url =
        Uri.parse("${AppConfig.RAW_BASE_URL}/api/videos/$videoId/share");

    final body = jsonEncode({
      "user_identifier": _getUserId(),
      "platform": platform, // whatsapp, instagram, facebook, twitter, copy_link, other
    });

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "App-Language": app_language.$,
      },
      body: body,
    );

    log('URL (shareVideo) : ${response.request?.url}');
    log('Body : $body');
    log('Response : ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return shareResponseFromJson(response.body);
    } else {
      throw Exception('Failed to share video: ${response.statusCode}');
    }
  }
}

