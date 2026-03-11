import 'package:flutter/material.dart';
import '../data_model/video_response.dart';
import '../repositories/video_repository.dart';
import '../my_theme.dart';
import '../helpers/shared_value_helper.dart';
import '../screens/login.dart';

class CommentsScreen extends StatefulWidget {
  final int videoId;

  const CommentsScreen({Key? key, required this.videoId}) : super(key: key);

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final VideoRepository _videoRepository = VideoRepository();
  final TextEditingController _commentController = TextEditingController();
  List<Comment> _comments = [];
  bool _isLoading = true;
  bool _isPosting = false;
  int _currentPage = 1;
  bool _hasMore = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadComments();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _commentController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (_hasMore && !_isLoading) {
        _loadMoreComments();
      }
    }
  }

  Future<void> _loadComments() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await _videoRepository.getComments(widget.videoId);
      setState(() {
        _comments = response.data;
        _hasMore = response.meta != null &&
            response.meta!.currentPage! < response.meta!.lastPage!;
        _isLoading = false;
      });
    } catch (e) {
      print("Error loading comments: $e");
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load comments')),
      );
    }
  }

  Future<void> _loadMoreComments() async {
    if (_isLoading || !_hasMore) return;

    setState(() {
      _isLoading = true;
    });

    try {
      _currentPage++;
      final response =
          await _videoRepository.getComments(widget.videoId, page: _currentPage);
      setState(() {
        _comments.addAll(response.data);
        _hasMore = response.meta != null &&
            response.meta!.currentPage! < response.meta!.lastPage!;
        _isLoading = false;
      });
    } catch (e) {
      print("Error loading more comments: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _postComment() async {
    if (_commentController.text.trim().isEmpty) return;
    if (_isPosting) return;

    setState(() {
      _isPosting = true;
    });

    try {
      final comment = await _videoRepository.addComment(
        videoId: widget.videoId,
        comment: _commentController.text.trim(),
        username: user_name.$ ?? "User",
      );

      setState(() {
        _comments.insert(0, comment);
        _commentController.clear();
        _isPosting = false;
      });
    } catch (e) {
      print("Error posting comment: $e");
      setState(() {
        _isPosting = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to post comment')),
      );
    }
  }

  Future<void> _deleteComment(int commentId) async {
    try {
      final success = await _videoRepository.deleteComment(commentId);
      if (success) {
        setState(() {
          _comments.removeWhere((c) => c.id == commentId);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Comment deleted')),
        );
      }
    } catch (e) {
      print("Error deleting comment: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete comment')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Comments'),
        backgroundColor: MyTheme.accent_color,
      ),
      body: Column(
        children: [
          Expanded(
            child: _isLoading && _comments.isEmpty
                ? Center(child: CircularProgressIndicator())
                : _comments.isEmpty
                    ? Center(
                        child: Text(
                          'No comments yet.\nBe the first to comment!',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        itemCount: _comments.length + (_hasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == _comments.length) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }

                          final comment = _comments[index];
                          return _buildCommentItem(comment);
                        },
                      ),
          ),
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildCommentItem(Comment comment) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: MyTheme.accent_color,
        child: Text(
          comment.username[0].toUpperCase(),
          style: TextStyle(color: Colors.white),
        ),
      ),
      title: Text(
        comment.username,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(comment.comment),
          if (comment.createdAt != null)
            Text(
              _formatDate(comment.createdAt!),
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
        ],
      ),
      trailing: IconButton(
        icon: Icon(Icons.delete_outline, color: Colors.red),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Delete Comment'),
              content: Text('Are you sure you want to delete this comment?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _deleteComment(comment.id);
                  },
                  child: Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Add a comment...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              maxLines: null,
            ),
          ),
          SizedBox(width: 8),
          IconButton(
            icon: _isPosting
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(Icons.send, color: MyTheme.accent_color),
            onPressed: _isPosting ? null : _postComment,
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 7) {
        return '${date.day}/${date.month}/${date.year}';
      } else if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return dateString;
    }
  }
}

