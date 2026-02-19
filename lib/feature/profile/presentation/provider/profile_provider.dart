import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Captain/feature/profile/data/model/history_model.dart';
import 'package:Captain/feature/profile/data/model/wallet_model.dart';

class ProfileProvider extends ChangeNotifier {
  String selectedGender = "";
  void selectGender(String gender) {
    selectedGender = gender;
    notifyListeners();
  }

  final List<String> genders = ["Male", "Female", "Other"];
  TextEditingController emailController = TextEditingController(text: "rehman@yahoo.com");

  TextEditingController nameController = TextEditingController(text: "rehman kunda");
  TextEditingController phoneNumberController = TextEditingController(text: "98715 32258");
  TextEditingController birthController = TextEditingController(text: "09/08/2001");
  TextEditingController topUpController = TextEditingController(text: '350.00');
  TextEditingController contactUsNameController = TextEditingController();
  TextEditingController contactUsEmailController = TextEditingController();
  TextEditingController contactUsPhoneController = TextEditingController();
  TextEditingController contactUsDescriptionController = TextEditingController();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode profileEmailFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneNumberFocusNode = FocusNode();
  final FocusNode birthFocusNode = FocusNode();

  final FocusNode contactUsNameFocusNode = FocusNode();
  final FocusNode contactUsEmailFocusNode = FocusNode();
  final FocusNode contactUsPhoneFocusNode = FocusNode();
  final FocusNode contactUsDescriptionFocusNode = FocusNode();
  final FocusNode complainFocusNode = FocusNode();

  void unfocusAllFields() {
    emailFocusNode.unfocus();
    profileEmailFocusNode.unfocus();
    nameFocusNode.unfocus();
    phoneNumberFocusNode.unfocus();
    birthFocusNode.unfocus();
    contactUsNameFocusNode.unfocus();
    contactUsEmailFocusNode.unfocus();
    contactUsPhoneFocusNode.unfocus();
    contactUsDescriptionFocusNode.unfocus();
    complainFocusNode.unfocus();
    complainFocusNode.unfocus();
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    phoneNumberController.dispose();
    birthController.dispose();
    topUpController.dispose();
    emailFocusNode.dispose();
    profileEmailFocusNode.dispose();
    nameFocusNode.dispose();
    phoneNumberFocusNode.dispose();
    birthFocusNode.dispose();
    complainFocusNode.dispose();
    super.dispose();
  }

  File? profileImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      profileImage = File(pickedFile.path);
      setProfileImage(File(pickedFile.path));
      notifyListeners();
    }
  }

  void setProfileImage(File image) {
    profileImage = image;
    notifyListeners();
  }

  final List<PrizeModel> dummyPrizeList = [
    PrizeModel(id: 123456789789, title: 'Qadim Ram Agrawal', prize: 1500, day: 'Today'),
    PrizeModel(id: 123456789789, title: 'Refer Earn', prize: 1500, day: 'Today'),
    PrizeModel(id: 123456789789, title: '#ACR148851', prize: 50, day: 'Yesterday'),
    PrizeModel(id: 123456789789, title: 'Sirish De', prize: 1500, day: '2 Day'),
    PrizeModel(id: 123456789789, title: 'Kalpit Sahota', prize: 1500, day: '8 Day'),
  ];
}
