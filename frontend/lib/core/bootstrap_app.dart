import 'dart:io';

import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:taxzilla_app/core/amplify_configuration.dart';
import 'package:taxzilla_app/core/firebase_options.dart';
import 'package:taxzilla_app/shared/presentation/bindings/main_bindings.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_env.dart';

Future<void> bootstrapApp() async {
  await configureAmplify();
  await configureFirebase();
  await MainBindings().dependencies();
  setWebUrlStrategy();
}

void setWebUrlStrategy() {
  setUrlStrategy(PathUrlStrategy());
}

Future<void> configureAmplify() async {
  try {
    final AmplifyAuthCognito auth = AmplifyAuthCognito(
      secureStorageFactory: AmplifySecureStorage.factoryFrom(
        webOptions: WebSecureStorageOptions(
          persistenceOption: WebPersistenceOption.indexedDB,
        ),
      ),
    );
    await Amplify.addPlugin(auth);
    await Amplify.configure(
        AppEnv.isProd ? amplifyProductionConfig : amplifyConfig);
  } on Exception catch (e) {
    safePrint('An error occurred configuring Amplify: $e');
  }
}

Future<void> configureFirebase() async {
  if (kIsWeb || !Platform.isLinux) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  // final fcmToken = await FirebaseMessaging.instance
  //     .getToken(vapidKey: AppConstants.vapidKey);
  //
  // debugPrint(fcmToken);
}
