import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:taxzilla_app/core/bootstrap_app.dart';
import 'package:taxzilla_app/core/taxzilla_app.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_env.dart';

Future<void> main() async {
  runZonedGuarded(() async {
    // BindingBase.debugZoneErrorsAreFatal = false;
    WidgetsFlutterBinding.ensureInitialized();
    await bootstrapApp();
    await SentryFlutter.init(
      (options) {
        options.dsn = AppConstants.sentryDSN;
        options.tracesSampleRate = 1.0;
        options.profilesSampleRate = 1.0;
        options.environment = kDebugMode
            ? 'dev'
            : AppEnv.isProd
                ? 'prod'
                : 'stag';
      },
      appRunner: () => runApp(const TaxzillaApp()),
    );
  }, (exception, stackTrace) async {
    await Sentry.captureException(exception, stackTrace: stackTrace);
  });
}
