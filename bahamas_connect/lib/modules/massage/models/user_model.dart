class ChatUser {
  final String id;
  final String email;
  final String name;
  final String image;
  final String fcmToken;

  ChatUser({
    required this.id,
    required this.email,
    required this.name,
    required this.image,
    required this.fcmToken,
  });

  factory ChatUser.fromMap(Map<String, dynamic> map, String id) {

    return ChatUser(
      id: id,
      email: map['email'],
      name: map['name'],
      image: map['image'] ?? null,
      fcmToken: map['fcmToken'],
    );
  }

  Map<String, dynamic> toMap() {
    return {


      'email': email,
      'name': name,
      'image': image,
      'fcmToken': fcmToken,
    };
  }
}