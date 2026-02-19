import 'package:Captain/feature/auth/presentation/view/login/login_screen.dart';
import 'package:Captain/feature/auth/presentation/view/login/send_verification_code.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/bank_detail_screen.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/document_verification_screen.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/sign_up_screen.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/vehicle_registration_screen.dart';
import 'package:Captain/feature/auth/presentation/view/splash_screen/splash_screen.dart';
import 'package:Captain/feature/auth/presentation/view/verify_otp/verify_otp_screen.dart';
import 'package:Captain/feature/auth/presentation/view/welcome_screen/welcome_screen.dart';
import 'package:Captain/feature/bottomnavigationbar/presentation/view/bottom_navigation_screen.dart';
import 'package:Captain/feature/chat/presentation/view/chat_with_driver_screen.dart';
import 'package:Captain/feature/home/presentation/view/customer_otp_verification.dart';
import 'package:Captain/feature/home/presentation/view/home_screen.dart';
import 'package:Captain/feature/home/presentation/view/incoming_booking_screen.dart';
import 'package:Captain/feature/home/presentation/view/notification_screen.dart';
import 'package:Captain/feature/home/presentation/view/order_complete_screen.dart';
import 'package:Captain/feature/home/presentation/view/payment_complete_screen.dart';
import 'package:Captain/feature/home/presentation/view/pick_up_screen.dart';
import 'package:Captain/feature/home/presentation/view/ride_detail_screen.dart';
import 'package:Captain/feature/offers/presentation/view/edit_offer_screen.dart';
import 'package:Captain/feature/offers/presentation/view/offer_screen.dart';
import 'package:Captain/feature/profile/presentation/view/contact_us_screen.dart';
import 'package:Captain/feature/profile/presentation/view/edit_profile_screen.dart';
import 'package:Captain/feature/profile/presentation/view/privacy_policy_screen.dart';
import 'package:Captain/feature/profile/presentation/view/profile_screen.dart';
import 'package:Captain/feature/profile/presentation/view/wallet/wallet_screen.dart';
import 'package:Captain/feature/profile/presentation/view/wallet/withdraw_screen.dart';
import 'package:Captain/feature/ride/presentation/view/cancel_ride_detail_screen.dart';
import 'package:Captain/feature/ride/presentation/view/complete_ride_detail_screen.dart';
import 'package:Captain/feature/ride/presentation/view/my_ride_screen.dart';
import 'package:Captain/core/constants/app_imports.dart';

GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// ------------------  List of all GoRouter Routs ------------------

final goRoutePage = GoRouter(
  initialLocation: Routes.initial.path,
  navigatorKey: rootNavigatorKey,
  routes: [
    /// Splash Screen
    GoRoute(
      name: Routes.initial.name,
      path: Routes.initial.path,
      pageBuilder: (context, state) {
        return const NoTransitionPage(child: SplashScreen());
      },
    ),

    ///login & Sign up Flow
    /// welcome Screen
    GoRoute(
      name: Routes.welcomeScreen.name,
      path: Routes.welcomeScreen.path,
      pageBuilder: (context, state) {
        return const NoTransitionPage(child: WelcomeScreen());
      },
    ),

    GoRoute(
      name: Routes.loginScreen.name,
      path: Routes.loginScreen.path,
      pageBuilder: (context, state) {
        return const NoTransitionPage(child: LoginScreen());
      },
    ),
    GoRoute(
      name: Routes.sendVerificationCodeScreen.name,
      path: Routes.sendVerificationCodeScreen.path,
      pageBuilder: (context, state) {
        return const NoTransitionPage(child: SendVerificationCodeScreen());
      },
    ),

    GoRoute(
      name: Routes.signUpScreen.name,
      path: Routes.signUpScreen.path,
      pageBuilder: (context, state) {
        return const NoTransitionPage(child: SignUpScreen());
      },
    ),
    GoRoute(
      name: Routes.documentVerificationScreen.name,
      path: Routes.documentVerificationScreen.path,
      pageBuilder: (context, state) {
        final data = state.uri.queryParameters[AppConstants.isFromProfile];
        final isFromProfile = data == 'true' ? true : false;
        return NoTransitionPage(child: DocumentVerificationScreen(isFromProfile: isFromProfile));
      },
    ),
    GoRoute(
      name: Routes.vehicleRegistrationScreen.name,
      path: Routes.vehicleRegistrationScreen.path,
      pageBuilder: (context, state) {
        final data = state.uri.queryParameters[AppConstants.isFromProfile];
        final isFromProfile = data == 'true' ? true : false;
        return NoTransitionPage(child: VehicleRegistrationScreen(isFromProfile: isFromProfile));
      },
    ),
    GoRoute(
      name: Routes.bankDetailScreen.name,
      path: Routes.bankDetailScreen.path,
      pageBuilder: (context, state) {
        final data = state.uri.queryParameters[AppConstants.isFromProfile];
        final isFromProfile = data == 'true' ? true : false;
        return NoTransitionPage(child: BankDetailScreen(isFromProfile: isFromProfile));
      },
    ),
    GoRoute(
      name: Routes.verifyOtpScreen.name,
      path: Routes.verifyOtpScreen.path,
      pageBuilder: (context, state) {
        final userInput = state.uri.queryParameters[AppConstants.otpInput] ?? '';

        return NoTransitionPage(child: VerifyOtpScreen(userInput: userInput));
      },
    ),

    GoRoute(
      name: Routes.editProfileScreen.name,
      path: Routes.editProfileScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: EditProfileScreen());
      },
    ),

    GoRoute(
      name: Routes.walletScreen.name,
      path: Routes.walletScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: WalletScreen());
      },
    ),
    GoRoute(
      name: Routes.withdrawScreen.name,
      path: Routes.withdrawScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: WithdrawScreen());
      },
    ),

    GoRoute(
      name: Routes.privacyPolicyScreen.name,
      path: Routes.privacyPolicyScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: PrivacyPolicyScreen());
      },
    ),
    GoRoute(
      name: Routes.contactUsScreen.name,
      path: Routes.contactUsScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: ContactUsScreen());
      },
    ),

    GoRoute(
      name: Routes.notificationScreen.name,
      path: Routes.notificationScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: NotificationScreen());
      },
    ),

    /// chat with driver
    GoRoute(
      name: Routes.chatWithDriverScreen.name,
      path: Routes.chatWithDriverScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: ChatWithDriverScreen());
      },
    ),

    GoRoute(
      name: Routes.editOfferScreen.name,
      path: Routes.editOfferScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: EditOfferScreen());
      },
    ),
    GoRoute(
      name: Routes.completeRideDetailScreen.name,
      path: Routes.completeRideDetailScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: CompleteRideDetailScreen());
      },
    ),
    GoRoute(
      name: Routes.cancelRideDetailScreen.name,
      path: Routes.cancelRideDetailScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: CancelRideDetailScreen());
      },
    ),
    GoRoute(
      name: Routes.incomingBookingScreen.name,
      path: Routes.incomingBookingScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: IncomingBookingScreen());
      },
    ),
    GoRoute(
      name: Routes.rideDetailScreen.name,
      path: Routes.rideDetailScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: RideDetailScreen());
      },
    ),
    GoRoute(
      name: Routes.orderCompleteScreen.name,
      path: Routes.orderCompleteScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: OrderCompleteScreen());
      },
    ),
    GoRoute(
      name: Routes.pickUpScreen.name,
      path: Routes.pickUpScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: PickUpScreen());
      },
    ),
    GoRoute(
      name: Routes.customerOtpVerification.name,
      path: Routes.customerOtpVerification.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: CustomerOtpVerification());
      },
    ),
    GoRoute(
      name: Routes.paymentCompleteScreen.name,
      path: Routes.paymentCompleteScreen.path,
      pageBuilder: (context, state) {
        return NoTransitionPage(child: PaymentCompleteScreen());
      },
    ),

    /// ------------------- HomeScreen With BottomBar
    StatefulShellRoute.indexedStack(
      builder: (BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) {
        return BottomNavigationScreen(
          navigationShell: navigationShell,
        );
      },
      branches: <StatefulShellBranch>[
        /// ------------------ Home view bottom tab ------------------
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              name: Routes.homeScreen.name,
              path: Routes.homeScreen.path,
              pageBuilder: (context, state) {
                return NoTransitionPage(child: HomeScreen());
              },
            ),
          ],
        ),

        /// ------------------ promosScreen view ------------------
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              name: Routes.myRideScreen.name,
              path: Routes.myRideScreen.path,
              pageBuilder: (context, state) {
                return NoTransitionPage(child: MyRideScreen());
              },
            ),
          ],
        ),

        /// ------------------ promosScreen view ------------------
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              name: Routes.offerScreen.name,
              path: Routes.offerScreen.path,
              pageBuilder: (context, state) {
                return NoTransitionPage(child: OfferScreen());
              },
            ),
          ],
        ),

        /// ------------------ profileScreen view ------------------
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              name: Routes.profileScreen.name,
              path: Routes.profileScreen.path,
              pageBuilder: (context, state) {
                return NoTransitionPage(child: ProfileScreen());
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
