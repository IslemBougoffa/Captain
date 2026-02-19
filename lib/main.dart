// // import 'package:flutter/material.dart';
// // import 'package:Captain/my_app.dart';

// // import 'init.dart';

// // Future<void> main() async {
// //   await initializeApp();
// //   runApp(const MyApp());
// // }
// import 'package:Captain/core/di/injection_container.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:Captain/my_app.dart';
// import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';
// import 'init.dart';
// import 'package:firebase_core/firebase_core.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await EasyLocalization.ensureInitialized(); 

//   //firebase
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   // await init();

//   runApp(
//     EasyLocalization(
//       // ✅ AJOUT
//       supportedLocales: const [Locale('fr'), Locale('ar'), Locale('en')],
//       path: 'assets/translations',
//       fallbackLocale: const Locale('fr'),
//       child: const MyApp(),
//     ),
//   );
// }


import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/di/injection_container.dart' as di;
import 'my_app.dart';
import 'init.dart'; // إذا باش تستعمل initializeApp للـ orientation

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // ✅ orientation (اختياري)
  await initializeApp();

  // ✅ Firebase لازم قبل أي Auth/Firestore
  await Firebase.initializeApp();

  // ✅ DI بعد Firebase
  await di.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('fr'), Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('fr'),
      child: const MyApp(),
    ),
  );
}
