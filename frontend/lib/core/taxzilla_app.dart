import 'package:flutter/material.dart';
import 'package:flutter_kit/util/scroll_behaviour/scroll_behaviour.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:taxzilla_app/modules/auth/presentation/bindings/auth_bindings.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_pages.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_theme.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_service.dart';

class TaxzillaApp extends StatelessWidget {
  const TaxzillaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return GetMaterialApp(
          title: 'TAXZILLA',
          defaultTransition: Transition.downToUp,
          themeMode: ThemeMode.system,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          getPages: AppPages.pages,
          initialRoute: AppRoutes.boarding,
          initialBinding: AuthBindings(),
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: [const Locale('en', 'IN')],
          locale: const Locale('en', 'IN'),
          fallbackLocale: const Locale('en', 'IN'),
          translations: AppTranslation(),
          scrollBehavior: AppScrollBehavior(),
          navigatorObservers: [
            SentryNavigatorObserver(),
          ],
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
