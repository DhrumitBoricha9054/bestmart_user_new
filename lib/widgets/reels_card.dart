import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../my_theme.dart';
import '../data_model/video_response.dart';
import '../repositories/video_repository.dart';
import '../screens/comments_screen.dart';

class ReelsCard extends StatefulWidget {
  final Video video;
  final VoidCallback? onVideoChanged;

  const ReelsCard({
    Key? key,
    required this.video,
    this.onVideoChanged,
  }) : super(key: key);

  @override
  State<ReelsCard> createState() => _ReelsCardState();
}

class _ReelsCardState extends State<ReelsCard> {
  late WebViewController _webViewController;
  bool _isLiked = false;
  int _likeCount = 0;
  int _commentCount = 0;
  bool _isVideoLoaded = false;
  bool _isLoadingLike = false;
  final VideoRepository _videoRepository = VideoRepository();

  @override
  void initState() {
    super.initState();
    _isLiked = widget.video.isLiked;
    _likeCount = widget.video.likesCount;
    _commentCount = widget.video.commentsCount;
    _initializeVideoPlayer();
  }

  @override
  void didUpdateWidget(ReelsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.video.id != widget.video.id) {
      _isLiked = widget.video.isLiked;
      _likeCount = widget.video.likesCount;
      _commentCount = widget.video.commentsCount;
      _initializeVideoPlayer();
    }
  }

  void _initializeVideoPlayer() {
    if (widget.video.videoUrl.isNotEmpty) {
      _webViewController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageFinished: (String url) {
              setState(() {
                _isVideoLoaded = true;
              });
            },
            onWebResourceError: (WebResourceError error) {
              print("Web resource error: $error");
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.video.videoUrl));
    }
  }

  Future<void> _toggleLike() async {
    if (_isLoadingLike) return;

    setState(() {
      _isLoadingLike = true;
    });

    try {
      final response = await _videoRepository.likeVideo(widget.video.id);
      setState(() {
        _isLiked = response.isLiked;
        _likeCount = response.likesCount;
        _isLoadingLike = false;
      });
    } catch (e) {
      print("Error toggling like: $e");
      setState(() {
        _isLoadingLike = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to like video')),
      );
    }
  }

  void _showComments() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CommentsScreen(videoId: widget.video.id),
      ),
    ).then((_) {
      // Refresh comment count when returning
      _refreshCommentCount();
    });
  }

  Future<void> _refreshCommentCount() async {
    try {
      final commentResponse = await _videoRepository.getComments(widget.video.id);
      if (mounted) {
        setState(() {
          _commentCount = commentResponse.data.length;
        });
      }
    } catch (e) {
      print("Error refreshing comments: $e");
    }
  }

  Future<void> _shareVideo() async {
    try {
      final shareResponse = await _videoRepository.shareVideo(
        videoId: widget.video.id,
        platform: 'other',
      );

      final shareMessage = '''
🎬 ${widget.video.title ?? 'Check out this video!'}

${widget.video.description ?? ''}

Watch here: ${shareResponse.shareUrl}
''';

      await Share.share(shareMessage);
    } catch (e) {
      print("Error sharing video: $e");
      // Fallback to simple share
      final shareMessage = '''
🎬 ${widget.video.title ?? 'Check out this video!'}

${widget.video.description ?? ''}

${widget.video.videoUrl}
''';
      await Share.share(shareMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.video.videoUrl.isEmpty) {
      return SizedBox.shrink();
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: screenHeight,
      width: screenWidth,
      child: Stack(
        children: [
          // Video Player Section - Full Screen
          Positioned.fill(
            child: Container(
              color: Colors.black,
              child: _isVideoLoaded
                  ? WebViewWidget(controller: _webViewController)
                  : Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.accent_color,
                      ),
                    ),
            ),
          ),

          // Right Side Action Buttons (Like, Comment, Share)
          Positioned(
            right: 12,
            bottom: 60,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildVerticalActionButton(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  count: _likeCount,
                  isActive: _isLiked,
                  activeColor: Colors.red,
                  onTap: _toggleLike,
                  isLoading: _isLoadingLike,
                ),
                SizedBox(height: 12),
                _buildVerticalActionButton(
                  icon: Icons.comment_outlined,
                  count: _commentCount,
                  isActive: false,
                  activeColor: Colors.grey,
                  onTap: _showComments,
                ),
                SizedBox(height: 12),
                _buildVerticalActionButton(
                  icon: Icons.share_outlined,
                  count: null,
                  isActive: false,
                  activeColor: Colors.grey,
                  onTap: _shareVideo,
                ),
              ],
            ),
          ),

          // Bottom Section: User Info and Description
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.9),
                  ],
                ),
              ),
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Username
                  if (widget.video.username != null &&
                      widget.video.username!.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          '@${widget.video.username}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  SizedBox(height: 8),

                  // Description
                  if (widget.video.description != null &&
                      widget.video.description!.isNotEmpty)
                    Text(
                      widget.video.description!,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),

                  // Title (if different from description)
                  if (widget.video.title != null &&
                      widget.video.title!.isNotEmpty &&
                      widget.video.title != widget.video.description)
                    Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        widget.video.title!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                  // Views count
                  Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      '${_formatCount(widget.video.views)} views',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalActionButton({
    required IconData icon,
    int? count,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
    bool isLoading = false,
  }) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLoading)
              SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: activeColor,
                ),
              )
            else
              Icon(
                icon,
                color: isActive ? activeColor : Colors.white,
                size: 28,
              ),
            if (count != null && count > 0) ...[
              SizedBox(height: 2),
              Text(
                _formatCount(count),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}

