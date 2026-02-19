import 'dart:async';

import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/auth/data/model/services/auth_service.dart';
import 'package:Captain/feature/auth/data/model/vehicle_model.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool isCheaked = false;
  bool isLoading = false;
  String errorMessage = "";

  final AuthService _authService = AuthService();
  String selectedGender = "";

  // ✅ IMPORTANT: prevent notify after dispose
  bool _disposed = false;

  void safeNotify() {
    if (_disposed) return;
    notifyListeners();
  }

  void selectGender(String gender) {
    selectedGender = gender;
    safeNotify();
  }

  void isAgree(bool value) {
    isCheaked = value;
    safeNotify();
  }

  final List<String> genders = ["Male", "Female", "Other"];

  // Controllers
  final TextEditingController emailPhoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController signUpEmailController = TextEditingController();
  final TextEditingController profileEmailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController loginpasswordController = TextEditingController();
  final TextEditingController referralCodeController = TextEditingController();
  final TextEditingController birthController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  // FocusNodes
  final FocusNode emailPhoneFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode signUpEmailFocusNode = FocusNode();
  final FocusNode profileEmailFocusNode = FocusNode();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode phoneNumberFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode loginpasswordFocusNode = FocusNode();
  final FocusNode referralCodeFocusNode = FocusNode();
  final FocusNode birthFocusNode = FocusNode();
  final FocusNode otpFocusNode = FocusNode();

  void unfocusAllFields() {
    emailFocusNode.unfocus();
    emailPhoneFocusNode.unfocus();
    signUpEmailFocusNode.unfocus();
    profileEmailFocusNode.unfocus();
    nameFocusNode.unfocus();
    passwordFocusNode.unfocus();
    loginpasswordFocusNode.unfocus();
    phoneNumberFocusNode.unfocus();
    referralCodeFocusNode.unfocus();
    birthFocusNode.unfocus();
    otpFocusNode.unfocus();
  }

  // ===================== OTP TIMER =====================
  int _remainingSeconds = 60;
  int get remainingSeconds => _remainingSeconds;

  Timer? _timer;

  void startCountdown() {
    _timer?.cancel();
    _remainingSeconds = 60;
    safeNotify();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_disposed) {
        timer.cancel();
        return;
      }

      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        safeNotify();
      } else {
        timer.cancel();
        safeNotify();
      }
    });
  }

  void resendOtp() {
    startCountdown();
  }

  // ===================== Document Verification =====================
  String birthCerImage = '';
  String certificationRegImage = '';
  String drivingLicImage = '';
  String idProofImage = '';
  String panCardImage = '';

  void setBirthCertificate(String path) {
    birthCerImage = path;
    safeNotify();
  }

  void setCertificateOfRegistration(String path) {
    certificationRegImage = path;
    safeNotify();
  }

  void setDrivingLicense(String path) {
    drivingLicImage = path;
    safeNotify();
  }

  void setIdProof(String path) {
    idProofImage = path;
    safeNotify();
  }

  void setPanCard(String path) {
    panCardImage = path;
    safeNotify();
  }

  // ===================== Vehicle Registration =====================
  final List<VehicleModel> suggestionsList = [
    VehicleModel(name: 'Waw', asset: AppAssets.autoImage),
    VehicleModel(name: 'Moto', asset: AppAssets.bikeImage),
    VehicleModel(name: 'Taxi', asset: AppAssets.cabImage),
  ];

  int? selectedVehicleType;

  void selectVehicleType({required int index}) {
    selectedVehicleType = index;
    safeNotify();
  }

  List<String> reasons = [
    "Maximum 2 personnes à l’arrière",
    "Il est interdit de manger dans la voiture",
    "Désolé, les animaux ne sont pas autorisés",
    "Merci de ne pas fumer dans la voiture",
    "Alcool interdit (bouteilles ouvertes ou fermées)",
  ];

  int? selectedReason;

  void selectReasons(int reason) {
    selectedReason = reason;
    safeNotify();
  }

  // ===================== AUTH =====================
  Future<bool> login() async {
    final email = emailController.text.trim();
    final password = loginpasswordController.text;

    if (!email.contains("@")) {
      errorMessage = "Email incorrecte";
      safeNotify();
      return false;
    }
    if (password.length < 6) {
      errorMessage = "Le mot de passe doit contenir au moins 6 caractères.";
      safeNotify();
      return false;
    }

    try {
      isLoading = true;
      errorMessage = "";
      safeNotify();

      final driverData = await _authService.loginDriver(
        email: email,
        password: password,
      );

      // ✅ stockage optionnel: driverData

      isLoading = false;
      safeNotify();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      safeNotify();
      return false;
    }
  }

  Future<bool> signUp() async {
    final name = nameController.text.trim();
    final email = signUpEmailController.text.trim();
    final phone = phoneNumberController.text.trim();
    final password = passwordController.text;

    if (name.length < 3) {
      errorMessage = "Nom trop court. (min. 3 caractères)";
      safeNotify();
      return false;
    }
    if (!email.contains("@")) {
      errorMessage = "Email incorrecte";
      safeNotify();
      return false;
    }
    if (phone.length != 8) {
      errorMessage = "Le numéro de téléphone doit contenir 8 chiffres...";
      safeNotify();
      return false;
    }
    if (password.length < 6) {
      errorMessage = "Le mot de passe doit contenir au moins 6 caractères.";
      safeNotify();
      return false;
    }

    final category = selectedVehicleType == 0
        ? "Waw"
        : selectedVehicleType == 1
        ? "Moto"
        : "Taxi";

    try {
      isLoading = true;
      errorMessage = "";
      safeNotify();

      await _authService.signUpDriver(
        name: name,
        email: email,
        phoneNumber: phone,
        password: password,
        deliveryCategory: category,
      );

      isLoading = false;
      safeNotify();
      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      safeNotify();
      return false;
    }
  }

  // ===================== DISPOSE =====================
  @override
  void dispose() {
    _disposed = true;

    _timer?.cancel();

    emailController.dispose();
    emailPhoneController.dispose();
    passwordController.dispose();
    signUpEmailController.dispose();
    loginpasswordController.dispose();
    profileEmailController.dispose();
    nameController.dispose();
    phoneNumberController.dispose();
    referralCodeController.dispose();
    birthController.dispose();
    otpController.dispose();

    emailFocusNode.dispose();
    emailPhoneFocusNode.dispose();
    signUpEmailFocusNode.dispose();
    profileEmailFocusNode.dispose();
    nameFocusNode.dispose();
    phoneNumberFocusNode.dispose();
    passwordFocusNode.dispose();
    loginpasswordFocusNode.dispose(); // ✅ important (tu l’avais oublié)
    referralCodeFocusNode.dispose();
    birthFocusNode.dispose();
    otpFocusNode.dispose();

    super.dispose();
  }
}