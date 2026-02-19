// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:Captain/core/constants/app_constants.dart';
// import 'package:Captain/core/di/injection_container.dart' as di;
// import 'package:Captain/core/routes/routes.dart';
// import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';
// import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
// import 'package:Captain/feature/home/presentation/provider/home_provider.dart';
// import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';
// import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
// import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
// import 'package:Captain/feature/ride/presentation/provider/book_ride_provider.dart';
// import 'package:provider/provider.dart';
// import 'core/theme/app_theme.dart';
// import 'core/utils/utils.dart';
// import 'package:Captain/core/theme/theme_provider.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => ThemeProvider()),
//         ChangeNotifierProvider(create: (_) => di.getIt<BottomBarProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<AuthenticationProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<ProfileProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<OffersProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<HomeProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<ChatProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<BookRideProvider>()),
//       ],
//       child: ScreenUtilInit(
//         designSize: const Size(screenWidth, screenHeight),
//         ensureScreenSize: true,
//         splitScreenMode: true,
//         minTextAdapt: true,
//         useInheritedMediaQuery: false,
//         builder: (context, child) {
        
//           // return MaterialApp.router(
//           //   debugShowCheckedModeBanner: false,
//           //   title: AppConstants.appName,
//           //   routerDelegate: goRoutePage.routerDelegate,
//           //   backButtonDispatcher: goRoutePage.backButtonDispatcher,
//           //   routeInformationParser: goRoutePage.routeInformationParser,
//           //   routeInformationProvider: goRoutePage.routeInformationProvider,
//           //   themeMode: ThemeMode.dark,
//           //   darkTheme: AppTheme.darkTheme,
//           // );
//           return Consumer<ThemeProvider>(
//   builder: (context, themeProvider, _) {
//     return MaterialApp.router(
//       debugShowCheckedModeBanner: false,
//       title: AppConstants.appName,

//  locale: context.locale, // ✅ AJOUT
//             supportedLocales: context.supportedLocales, // ✅ AJOUT
//             localizationsDelegates: context.localizationDelegates,
//       routerDelegate: goRoutePage.routerDelegate,
//       backButtonDispatcher: goRoutePage.backButtonDispatcher,
//       routeInformationParser: goRoutePage.routeInformationParser,
//       routeInformationProvider: goRoutePage.routeInformationProvider,

//       theme: AppTheme.lightTheme,
//       darkTheme: AppTheme.darkTheme,
//       themeMode: themeProvider.mode,
// // ✅ ici
//     );
//   },
// );


//         },
//       ),
//     );
//   }
// }

// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:Captain/core/constants/app_constants.dart';
// import 'package:Captain/core/di/injection_container.dart' as di;
// import 'package:Captain/core/routes/routes.dart';
// import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';
// import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
// import 'package:Captain/feature/home/presentation/provider/home_provider.dart';
// import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';
// import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
// import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
// import 'package:Captain/feature/ride/presentation/provider/book_ride_provider.dart';
// import 'package:provider/provider.dart';
// import 'core/theme/app_theme.dart';
// import 'core/utils/utils.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => di.getIt<BottomBarProvider>()),
//         ChangeNotifierProvider(
//           create: (_) => di.getIt<AuthenticationProvider>(),
//         ),
//         ChangeNotifierProvider(create: (_) => di.getIt<ProfileProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<OffersProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<HomeProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<ChatProvider>()),
//         ChangeNotifierProvider(create: (_) => di.getIt<BookRideProvider>()),
//       ],
//       child: ScreenUtilInit(
//         designSize: const Size(screenWidth, screenHeight),
//         ensureScreenSize: true,
//         splitScreenMode: true,
//         minTextAdapt: true,
//         useInheritedMediaQuery: false,
//         builder: (context, child) {
//           return MaterialApp.router(
//             debugShowCheckedModeBanner: false,
//             title: AppConstants.appName,

//             locale: context.locale, // ✅ AJOUT
//             supportedLocales: context.supportedLocales, // ✅ AJOUT
//             localizationsDelegates: context.localizationDelegates, // ✅ AJOUT

//             routerDelegate: goRoutePage.routerDelegate,
//             backButtonDispatcher: goRoutePage.backButtonDispatcher,
//             routeInformationParser: goRoutePage.routeInformationParser,
//             routeInformationProvider: goRoutePage.routeInformationProvider,
//             themeMode: ThemeMode.dark,
//             darkTheme: AppTheme.darkTheme,
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/constants/app_constants.dart';
import 'package:Captain/core/di/injection_container.dart' as di;
import 'package:Captain/core/routes/routes.dart';
import 'package:Captain/core/theme/theme_provider.dart';
import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';
import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
import 'package:Captain/feature/home/presentation/provider/home_provider.dart';
import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';
import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
import 'package:Captain/feature/ride/presentation/provider/book_ride_provider.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/utils.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di.getIt<BottomBarProvider>()),
        ChangeNotifierProvider(
          create: (_) => di.getIt<AuthenticationProvider>(),
        ),
        ChangeNotifierProvider(create: (_) => di.getIt<ProfileProvider>()),
        ChangeNotifierProvider(create: (_) => di.getIt<OffersProvider>()),
        ChangeNotifierProvider(create: (_) => di.getIt<HomeProvider>()),
        ChangeNotifierProvider(create: (_) => di.getIt<ChatProvider>()),
        ChangeNotifierProvider(create: (_) => di.getIt<BookRideProvider>()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(screenWidth, screenHeight),
        ensureScreenSize: true,
        splitScreenMode: true,
        minTextAdapt: true,
        useInheritedMediaQuery: false,
        builder: (context, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: AppConstants.appName,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,

            routerDelegate: goRoutePage.routerDelegate,
            backButtonDispatcher: goRoutePage.backButtonDispatcher,
            routeInformationParser: goRoutePage.routeInformationParser,
            routeInformationProvider: goRoutePage.routeInformationProvider,

            themeMode: context.watch<ThemeProvider>().mode,
            theme: AppTheme.darkTheme,
            darkTheme: AppTheme.lightTheme,
          );
        },
      ),
    );
  }
}