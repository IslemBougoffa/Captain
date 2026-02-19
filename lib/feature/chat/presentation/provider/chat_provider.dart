import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Captain/feature/chat/data/model/chat_with_other_data_model.dart';
import 'package:path/path.dart';

class ChatProvider extends ChangeNotifier {
  bool _isEmojiVisible = false;
  bool get isEmojiVisible => _isEmojiVisible;
  set isEmojiVisible(bool value) {
    _isEmojiVisible = value;
    notifyListeners(); // triggers rebuild
  }


  ///chat with other
  List<ChatWithDriverDataModel> sendMessageList = <ChatWithDriverDataModel>[];

  void getChat() {
    sendMessageList = [
      ChatWithDriverDataModel(dateTime: DateTime(2025, 4, 23, 10, 40), chat: "Testing Meta Creation", isSender: false, isSeen: true),
      ChatWithDriverDataModel(
        dateTime: DateTime(2025, 4, 23, 10, 41),
        chat: "Your order has been successfully accepted",
        isSender: false,
        isSeen: true,
      ),
      ChatWithDriverDataModel(
        dateTime: DateTime(2025, 4, 23, 10, 42),
        chat: "let’s go on vacation, i have exciting vacation plans!",
        isSender: true,
        isSeen: false,
      ),
      ChatWithDriverDataModel(
        dateTime: DateTime(2025, 4, 23, 10, 43),
        chat: "Hi, check out our new offers for the month",
        isSender: false,
        isSeen: false,
      ),
    ];
    notifyListeners();
  }

  ///select template
  String imageFile = "";

  Future<void> getImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);
    if (pickedFile == null) {
      log("No file selected");
      return;
    }
    imageFile = pickedFile.path;
    log("File selected: ${basename(imageFile)}");
    notifyListeners();
  }

  void removeImage(){
    imageFile = '';
    notifyListeners();
  }

  void sendMessage({required ChatWithDriverDataModel model}) {
    try {
      log("new message image ${model.image}");
      sendMessageList.add(model);
      if (imageFile.isNotEmpty) {
        imageFile = "";
      }
      log("new message image ${sendMessageList.last.image} :: ${sendMessageList.last.chat}");
      notifyListeners();
    } catch (e) {
      log("error while sending message :: $e");
    }
  }
}
