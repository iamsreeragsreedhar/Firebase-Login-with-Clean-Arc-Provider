import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:fire_bse/Feature/auth/Data/repository/auth_repository_impl.dart';
import 'package:fire_bse/Feature/auth/Domain/Repository/auth_repository.dart';
import 'package:fire_bse/Feature/auth/Domain/usecase/google_signin_usecase.dart';
import 'package:fire_bse/Feature/auth/Domain/usecase/login_usecase.dart';

import 'package:fire_bse/Feature/auth/Domain/usecase/signnup_usecase.dart';

import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/Loginprovider.dart';
import 'package:fire_bse/Feature/auth/Presenation/Screens/provider/SignupProvider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_messaging/firebase_messaging.dart';

final sl = GetIt.instance;

Future<void> init() async {
  ////// for getting forebase instance
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  ////// for getting firestore instance
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  ////////////////// for getting instance of repository impl instance
  sl.registerLazySingleton<auth_repository>(
    () => SignupRepositoryimpl(auth: sl(), firestore: sl()),
  );
  ////////////////// for getting instance of Signup usecase
  sl.registerLazySingleton<SignupUsecase>(
    () => SignupUsecase(repository: sl()),
  );
  ////////////////// for getting instance of Login usecase
  sl.registerLazySingleton<Loginusecase>(() => Loginusecase(repository: sl()));
  ////////////////// for getting instance of google Signin usecase
  sl.registerLazySingleton<GoogleSigninUsecase>(
    () => GoogleSigninUsecase(sl()),
  );

  sl.registerFactory(() => SignupProvider(usecase: sl()));
  sl.registerFactory(() => Loginprovider(usecase: sl(),sl()));
}
