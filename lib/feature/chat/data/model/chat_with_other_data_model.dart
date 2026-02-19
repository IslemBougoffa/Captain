
class ChatWithDriverDataModel {
  String chat;
  DateTime dateTime;
  bool isSender;
  bool isSeen;
  String? image;

  ChatWithDriverDataModel({
    required this.dateTime,
    required this.chat,
    required this.isSender,
    this.image,
    required this.isSeen,
  });
}
