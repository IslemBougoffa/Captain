import 'package:flutter/material.dart';

@immutable
class _AppRoute {
  final String path;
  final String name;

  const _AppRoute({required this.name, required this.path});
}

abstract class Routes {
  Routes._();

  /// Initial route
  static const initial = _AppRoute(name: _Names.initial, path: _Paths.initial);

  ///login  flow
  static const welcomeScreen = _AppRoute(name: _Names.welcomeScreen, path: _Paths.welcomeScreen);
  static const loginScreen = _AppRoute(name: _Names.loginScreen, path: _Paths.logInScreen);
  static const sendVerificationCodeScreen = _AppRoute(name: _Names.sendVerificationCodeScreen, path: _Paths.sendVerificationCodeScreen);
  static const verifyOtpScreen = _AppRoute(name: _Names.verifyOtpScreen, path: _Paths.verifyOtpScreen);

  /// signup flow

  static const signUpScreen = _AppRoute(name: _Names.signUpScreen, path: _Paths.signUpScreen);
  static const documentVerificationScreen = _AppRoute(name: _Names.documentVerificationScreen, path: _Paths.documentVerificationScreen);
  static const vehicleRegistrationScreen = _AppRoute(name: _Names.vehicleRegistrationScreen, path: _Paths.vehicleRegistrationScreen);
  static const bankDetailScreen = _AppRoute(name: _Names.bankDetailScreen, path: _Paths.bankDetailScreen);
  static const homeScreen = _AppRoute(name: _Names.homeScreen, path: _Paths.homeScreen);
  static const profileScreen = _AppRoute(name: _Names.profileScreen, path: _Paths.profileScreen);
  static const offerScreen = _AppRoute(name: _Names.offerScreen, path: _Paths.offerScreen);
  static const editOfferScreen = _AppRoute(name: _Names.editOfferScreen, path: _Paths.editOfferScreen);
  static const editProfileScreen = _AppRoute(name: _Names.editProfileScreen, path: _Paths.editProfileScreen);
  static const walletScreen = _AppRoute(name: _Names.walletScreen, path: _Paths.walletScreen);
  static const withdrawScreen = _AppRoute(name: _Names.withdrawScreen, path: _Paths.withdrawScreen);
  static const myRideScreen = _AppRoute(name: _Names.myRideScreen, path: _Paths.myRideScreen);
  static const completeRideDetailScreen = _AppRoute(name: _Names.completeRideDetailScreen, path: _Paths.completeRideDetailScreen);
  static const cancelRideDetailScreen = _AppRoute(name: _Names.cancelRideDetailScreen, path: _Paths.cancelRideDetailScreen);
  static const incomingBookingScreen = _AppRoute(name: _Names.incomingBookingScreen, path: _Paths.incomingBookingScreen);
  static const rideDetailScreen = _AppRoute(name: _Names.rideDetailScreen, path: _Paths.rideDetailScreen);
  static const orderCompleteScreen = _AppRoute(name: _Names.orderCompleteScreen, path: _Paths.orderCompleteScreen);
  static const pickUpScreen = _AppRoute(name: _Names.pickUpScreen, path: _Paths.pickUpScreen);
  static const customerOtpVerification = _AppRoute(name: _Names.customerOtpVerification, path: _Paths.customerOtpVerification);
  static const paymentCompleteScreen = _AppRoute(name: _Names.paymentCompleteScreen, path: _Paths.paymentCompleteScreen);
  static const privacyPolicyScreen = _AppRoute(name: _Names.privacyPolicyScreen, path: _Paths.privacyPolicyScreen);
  static const contactUsScreen = _AppRoute(name: _Names.contactUsScreen, path: _Paths.contactUsScreen);
  static const notificationScreen = _AppRoute(name: _Names.notificationScreen, path: _Paths.notificationScreen);

  /// Chat with driver Screen
  static const chatWithDriverScreen = _AppRoute(name: _Names.chatWithDriverScreen, path: _Paths.chatWithDriverScreen);
  static const drawerScreen =_AppRoute(name: _Names.drawerScreen, path: _Paths.drawerScreen);

}

abstract class _Paths {
  _Paths._();

  /// Initial path
  static const initial = '/';
  static const welcomeScreen = '/welcome-screen';

  /// Signup Flow
  static const logInScreen = '/logIn-screen';
  static const sendVerificationCodeScreen = '/send-verification-code-screen';
  static const verifyOtpScreen = '/verify-otp-screen';

  /// Signup Flow

  static const signUpScreen = '/sign-up-screen';
  static const documentVerificationScreen = '/document-verification-screen';
  static const vehicleRegistrationScreen = '/vehicle-registration-screen';
  static const bankDetailScreen = '/bank-detail-screen';
  static const homeScreen = '/home-screen';
  static const profileScreen = '/profile-screen';
  static const offerScreen = '/offers-screen';
  static const editOfferScreen = '/edit-offer-screen';
  static const editProfileScreen = '/edit-profile-screen';
  static const walletScreen = '/wallet-screen';
  static const withdrawScreen = '/withdraw-screen';
  static const myRideScreen = '/my-ride-screen';
  static const completeRideDetailScreen = '/complete-ride-detail-screen';
  static const cancelRideDetailScreen = '/cancel-ride-detail-screen';
  static const incomingBookingScreen = '/incoming-booking-screen';
  static const rideDetailScreen = '/ride-detail-screen';
  static const orderCompleteScreen = '/order-complete-screen';
  static const pickUpScreen = '/pick-up-screen';
  static const customerOtpVerification = '/customer-otp-verification';
  static const paymentCompleteScreen = '/payment-complete-screen';

  static const privacyPolicyScreen = '/privacy-policy-screen';
  static const contactUsScreen = '/contact-us-screen';
  static const chatWithDriverScreen = '/chat-with-driver-screen';
  static const notificationScreen = '/notification-screen';
  static const drawerScreen = '/drawer-screen';

  }

abstract class _Names {
  _Names._();

  /// Initial route name
  static const initial = 'Initial';

  ///login flow
  static const welcomeScreen = 'WelcomeScreen';
  static const loginScreen = 'LoginScreen';
  static const sendVerificationCodeScreen = 'SendVerificationCodeScreen';
  static const verifyOtpScreen = 'VerifyOtpScreen';

  ///signup flow
  static const signUpScreen = 'SignUpScreen';
  static const documentVerificationScreen = 'DocumentVerificationScreen';
  static const vehicleRegistrationScreen = 'VehicleRegistrationScreen';
  static const bankDetailScreen = 'BankDetailScreen';
  static const homeScreen = 'HomeScreen';
  static const profileScreen = 'ProfileScreen';
  static const offerScreen = 'OfferScreen';
  static const editOfferScreen = 'EditOfferScreen';
  static const editProfileScreen = 'EditProfileScreen';
  static const walletScreen = 'WalletScreen';
  static const withdrawScreen = 'WithdrawScreen';
  static const myRideScreen = 'MyRideScreen';
  static const completeRideDetailScreen = 'CompleteRideDetailScreen';
  static const cancelRideDetailScreen = 'CancelRideDetailScreen';
  static const incomingBookingScreen = 'IncomingBookingScreen';
  static const rideDetailScreen = 'RideDetailScreen';
  static const orderCompleteScreen = 'OrderCompleteScreen';
  static const pickUpScreen = 'PickUpScreen';
  static const customerOtpVerification = 'CustomerOtpVerification';
  static const paymentCompleteScreen = 'PaymentCompleteScreen';

  static const privacyPolicyScreen = 'PrivacyPolicyScreen';
  static const contactUsScreen = 'ContactUsScreen';
  static const chatWithDriverScreen = 'ChatWithDriverScreen';
  static const notificationScreen = 'NotificationScreen';

  static const drawerScreen = '/drawer-screen';
 }
