// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import 'core/di/injection_container.dart' as di;

// Future<void> initializeApp() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await di.init();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/di/injection_container.dart' as di;

Future<void> initializeApp() async {
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}
