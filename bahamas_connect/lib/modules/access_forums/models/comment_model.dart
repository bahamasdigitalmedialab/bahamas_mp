class CommentModel {
  final String id;
  final String content;
  final String userId;
  final String userName;
  final String threadContent;
  final dynamic userImage;
  final String createdAt;
  final String updatedAt;

  CommentModel({
    required this.id,
    required this.content,
    required this.userId,
    required this.userName,
    required this.threadContent,
    required this.userImage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['_id'],
      content: json['content'],
      userId: json['commented_by']['_id'],
      userName: json['commented_by']['name'],
      userImage: json['commented_by']['image'],
      threadContent: json['thread_id']['content'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'content': content,
      'commented_by': {
        '_id': userId,
        'name': userName,
        'image': userImage,
      },
      'thread_id':{
        'content' : threadContent
      },
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
