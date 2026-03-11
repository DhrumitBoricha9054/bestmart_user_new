import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../my_theme.dart';
import '../screens/filter.dart';
import '../screens/send_inquiry_shop.dart';
import '../screens/chat_view.dart';
import '../helpers/shared_value_helper.dart';
import '../screens/login.dart';

class YouTubeShortsCard extends StatefulWidget {
  final String? videoUrl;
  final String? description;
  final String? shopName;
  final String? offerText;
  final String? category;
  final String? address;
  final String? contact;
  final String? rating;

  const YouTubeShortsCard({
    Key? key,
    this.videoUrl,
    this.description,
    this.shopName,
    this.offerText,
    this.category,
    this.address,
    this.contact,
    this.rating,
  }) : super(key: key);

  @override
  State<YouTubeShortsCard> createState() => _YouTubeShortsCardState();
}

class _YouTubeShortsCardState extends State<YouTubeShortsCard> {
  late WebViewController _webViewController;
  bool _isLiked = false;
  bool _isDisliked = false;
  int _likeCount = 0;
  int _dislikeCount = 0;
  int _commentCount = 0;
  bool _isVideoLoaded = false;
  double _seekStartX = 0;
  double _seekCurrentX = 0;
  bool _isSeeking = false;
  String _seekDirection = ''; // 'forward' or 'backward'

  @override
  void initState() {
    super.initState();
    _initializeWebViewController();
  }

  void _initializeWebViewController() {
    if (widget.videoUrl != null && widget.videoUrl!.isNotEmpty) {
      String embedUrl = _convertToEmbedUrl(widget.videoUrl!);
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
        ..loadRequest(Uri.parse(embedUrl));
    }
  }

  String _convertToEmbedUrl(String url) {
    // Extract video ID from various YouTube URL formats
    String? videoId;

    if (url.contains('youtube.com/shorts/')) {
      videoId = url.split('youtube.com/shorts/')[1].split('?')[0];
    } else if (url.contains('youtu.be/')) {
      videoId = url.split('youtu.be/')[1].split('?')[0];
    } else if (url.contains('youtube.com/watch?v=')) {
      videoId = url.split('v=')[1].split('&')[0];
    } else if (url.contains('youtube.com/embed/')) {
      videoId = url.split('embed/')[1].split('?')[0];
    } else {
      // Assume it's already a video ID
      videoId = url;
    }

    // Return embed URL for YouTube Shorts
    return 'https://www.youtube.com/embed/$videoId?autoplay=0&controls=1&rel=0&modestbranding=1';
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likeCount = _likeCount > 0 ? _likeCount - 1 : 0;
      } else {
        _isLiked = true;
        _likeCount++;
        if (_isDisliked) {
          _isDisliked = false;
          _dislikeCount = _dislikeCount > 0 ? _dislikeCount - 1 : 0;
        }
      }
    });
  }

  void _toggleDislike() {
    setState(() {
      if (_isDisliked) {
        _isDisliked = false;
        _dislikeCount = _dislikeCount > 0 ? _dislikeCount - 1 : 0;
      } else {
        _isDisliked = true;
        _dislikeCount++;
        if (_isLiked) {
          _isLiked = false;
          _likeCount = _likeCount > 0 ? _likeCount - 1 : 0;
        }
      }
    });
  }

  void _showComments() {
    // TODO: Implement comments functionality
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Comments'),
        content: Text('Comments feature coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _shareVideo() async {
    if (widget.videoUrl == null || widget.videoUrl!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video link is unavailable')),
      );
      return;
    }

    final String message = '''
...Bestmart Offers Zone...

${widget.description != null && widget.description!.isNotEmpty ? 'Description: ${widget.description}\n' : ''}
${widget.offerText != null && widget.offerText!.isNotEmpty ? 'Offer: ${widget.offerText}\n' : ''}
${widget.category != null && widget.category!.isNotEmpty ? 'Category: ${widget.category}\n' : ''}
${widget.shopName != null && widget.shopName!.isNotEmpty ? 'Shop Name: ${widget.shopName}\n' : ''}
${widget.address != null && widget.address!.isNotEmpty ? 'Address: ${widget.address}\n' : ''}
${widget.contact != null && widget.contact!.isNotEmpty ? 'Contact: ${widget.contact}\n' : ''}

Watch the video: ${widget.videoUrl}
''';

    await Share.share(message);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.videoUrl == null || widget.videoUrl!.isEmpty) {
      return SizedBox.shrink();
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onHorizontalDragStart: (details) {
            _seekStartX = details.globalPosition.dx;
            setState(() {
              _isSeeking = true;
            });
          },
          onHorizontalDragUpdate: (details) {
            _seekCurrentX = details.globalPosition.dx;
            final diff = _seekCurrentX - _seekStartX;
            if (diff > 50) {
              setState(() {
                _seekDirection = 'forward';
              });
            } else if (diff < -50) {
              setState(() {
                _seekDirection = 'backward';
              });
            } else {
              setState(() {
                _seekDirection = '';
              });
            }
          },
          onHorizontalDragEnd: (details) {
            final diff = _seekCurrentX - _seekStartX;
            if (diff > 50) {
              _seekVideo('forward');
            } else if (diff < -50) {
              _seekVideo('backward');
            }
            setState(() {
              _isSeeking = false;
              _seekDirection = '';
            });
          },
          child: SizedBox(
            height: screenHeight,
            width: screenWidth,
            child: Stack(
              children: [
                // Video Player Section - Full Screen (YouTube Shorts style)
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

                // Seek Indicator Overlay
                if (_isSeeking)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.3),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _seekDirection == 'forward'
                                  ? Icons.fast_forward
                                  : _seekDirection == 'backward'
                                      ? Icons.fast_rewind
                                      : Icons.pause,
                              color: Colors.white,
                              size: 48,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // Right Side Action Buttons (Like, Dislike, Comment, Share) - Bottom Positioned
                Positioned(
                  right: 12,
                  bottom: 60, // Position at bottom
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildVerticalActionButton(
                        icon:
                            _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        count: _likeCount,
                        isActive: _isLiked,
                        activeColor: Colors.blue,
                        onTap: _toggleLike,
                        label: '',
                        alwaysShowCount: true,
                        showLabel: false,
                      ),
                      SizedBox(height: 12),
                      _buildVerticalActionButton(
                        icon: _isDisliked
                            ? Icons.thumb_down
                            : Icons.thumb_down_outlined,
                        count: null,
                        isActive: _isDisliked,
                        activeColor: Colors.red,
                        onTap: _toggleDislike,
                        label: 'Dislike',
                        showCount: false,
                      ),
                      SizedBox(height: 12),
                      _buildVerticalActionButton(
                        icon: Icons.comment_outlined,
                        count: _commentCount,
                        isActive: false,
                        activeColor: Colors.grey,
                        onTap: _showComments,
                        label: '',
                        showLabel: false,
                        alwaysShowCount: true,
                      ),
                      SizedBox(height: 12),
                      _buildVerticalActionButton(
                        icon: Icons.share_outlined,
                        count: null,
                        isActive: false,
                        activeColor: Colors.grey,
                        onTap: _shareVideo,
                        label: 'Share',
                        showCount: false,
                      ),
                    ],
                  ),
                ),

                // Bottom Section: Interested Button, Address, and Rating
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
                        // Seller Name and Interested Button
                        Row(
                          children: [
                            // Seller Name (flexible but not taking all space) with @ prefix
                            if (widget.shopName != null &&
                                widget.shopName!.isNotEmpty)
                              Flexible(
                                child: Text(
                                  widget.shopName!.startsWith('@')
                                      ? widget.shopName!
                                      : '@${widget.shopName!}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            SizedBox(width: 8),
                            // Interested Button (matching Subscribe button design from screenshot)
                            Container(
                              height: 36,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: TextButton(
                                onPressed: () {
                                  // TODO: Implement interested functionality
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content:
                                            Text('Interested button clicked!')),
                                  );
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  'Interested',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),

                        // Address and Rating
                        if (widget.address != null &&
                            widget.address!.isNotEmpty)
                          Text(
                            widget.address!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        if (widget.rating != null && widget.rating!.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.only(top: 6),
                            child: Row(
                              children: [
                                Text(
                                  '(',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 16,
                                ),
                                Text(
                                  widget.rating == '0' ? '4' : widget.rating!,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  ')',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _seekVideo(String direction) {
    // Seek video using JavaScript in WebView
    if (direction == 'forward') {
      _webViewController.runJavaScript('''
        var video = document.querySelector('video');
        if (video) {
          video.currentTime = Math.min(video.currentTime + 10, video.duration);
        }
      ''');
    } else if (direction == 'backward') {
      _webViewController.runJavaScript('''
        var video = document.querySelector('video');
        if (video) {
          video.currentTime = Math.max(video.currentTime - 10, 0);
        }
      ''');
    }
  }

  Widget _buildVerticalActionButton({
    required IconData icon,
    int? count,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
    required String label,
    bool alwaysShowCount = false,
    bool showCount = true,
    bool showLabel = true,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? activeColor : Colors.white,
              size: 28,
            ),
            if (showCount &&
                count != null &&
                (alwaysShowCount || count > 0)) ...[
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
            if (showLabel && label.isNotEmpty) ...[
              SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _buildBottomSheetItem(
                icon: Icons.description,
                title: 'Description',
                onTap: () {
                  Navigator.pop(context);
                  if (widget.description != null &&
                      widget.description!.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Description'),
                        content: Text(widget.description!),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No description available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.location_on,
                title: 'Address',
                onTap: () {
                  Navigator.pop(context);
                  if (widget.address != null && widget.address!.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Address'),
                        content: Text(widget.address!),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No address available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.phone,
                title: 'Call',
                onTap: () async {
                  Navigator.pop(context);
                  if (widget.contact != null && widget.contact!.isNotEmpty) {
                    final call = Uri.parse('tel:${widget.contact}');
                    if (await canLaunchUrl(call)) {
                      await launchUrl(call);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not make call')),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No contact number available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.directions,
                title: 'Direction',
                onTap: () async {
                  Navigator.pop(context);
                  if (widget.address != null && widget.address!.isNotEmpty) {
                    final url = Uri.parse(
                        'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(widget.address!)}');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url,
                          mode: LaunchMode.externalApplication);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not open maps')),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No address available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.send,
                title: 'Send Inquiry',
                onTap: () {
                  Navigator.pop(context);
                  if (!is_logged_in.$) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                    return;
                  }
                  if (widget.shopName != null && widget.shopName!.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SendInquiryShop(
                          shopName: widget.shopName!,
                          sellerId:
                              '', // You may need to pass seller ID if available
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Shop information not available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.chat,
                title: 'Chat',
                onTap: () {
                  Navigator.pop(context);
                  if (!is_logged_in.$) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                    return;
                  }
                  // Navigate to chat - you may need seller ID
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Chat feature - seller ID needed')),
                  );
                },
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 10),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSheetItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: MyTheme.accent_color),
      title: Text(title),
      onTap: onTap,
    );
  }
}
