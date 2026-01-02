import 'package:fire_bse/Core/router/Approutes.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/Login.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/Loginprovider.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/SignupProvider.dart';
import 'package:fire_bse/core/di/service_locator.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/Signup.dart';

import 'package:fire_bse/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();

  runApp(const MyApp());
  CustomQuickAlert.initialize(navigatorKey);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<SignupProvider>()),
        ChangeNotifierProvider(create: (_) => sl<Loginprovider>()),
      ],
      child: MaterialApp.router(
        routerConfig: routes,
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        //  home: NotificationPage(),
        // // home: Homepage(),
      ),
    );
  }
}
