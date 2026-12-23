import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:taxzilla_app/modules/auth/presentation/bindings/auth_bindings.dart';
import 'package:taxzilla_app/modules/auth/presentation/bindings/login_bindings.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/account_status/account_status_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/boarding/boarding_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/forgot_password/forgot_password_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/login_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_form.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/new_password_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/mfa/mfa_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/reset_password/reset_password_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/signup/signup_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/verify/verify_user_page.dart';
import 'package:taxzilla_app/modules/configs/presentation/bindings/configs_bindings.dart';
import 'package:taxzilla_app/modules/home/presentation/binding/dashboard_binding.dart';
import 'package:taxzilla_app/modules/home/presentation/binding/notification_binding.dart';
import 'package:taxzilla_app/modules/users/presentation/bindings/users_binding.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/dashboard_page.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/countries_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/branch_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/designation_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/permission_bindings.dart';
import 'package:taxzilla_app/modules/profile/presentation/binding/profile_binding.dart';
import 'package:taxzilla_app/modules/tasks/presentation/bindings/tasks_binding.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/auth_wrapper.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/connectivity_wrapper.dart';

class AppPages {
  static List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    GetPage<dynamic>(
      name: AppRoutes.boarding,
      page: () => const ConnectivityWrapper(child: BoardingPage()),
      bindings: [AuthBindings(), ConfigsBindings()],
    ),
    GetPage<dynamic>(
      name: AppRoutes.login,
      page: () => const ConnectivityWrapper(child: LoginPage()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.signup,
      page: () => const ConnectivityWrapper(child: SignupPage()),
      bindings: [
        CountriesBindings(),
        AuthBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.loginForm,
      page: () => const ConnectivityWrapper(child: LoginForm()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.forgotPassword,
      page: () => const ConnectivityWrapper(child: ForgotPasswordPage()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.resetPassword,
      page: () => const ConnectivityWrapper(child: ResetPasswordPage()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: '${AppRoutes.dashboard}*',
      page: () => const AuthWrapper(child: DashboardPage()),
      bindings: [
        UsersBindings(),
        ProfileBindings(),
        DesignationBindings(),
        PermissionBindings(),
        DashboardBindings(),
        NotificationBinding(),
        TasksBinding(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.mfa,
      page: () => const ConnectivityWrapper(child: MFAPage()),
      binding: BranchBindings(),
    ),
    GetPage<dynamic>(
      name: AppRoutes.totp,
      page: () => const ConnectivityWrapper(child: MFAPage(totpMfa: true)),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.newPassword,
      page: () => const ConnectivityWrapper(child: NewPasswordPage()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.accountStatus,
      page: () => const ConnectivityWrapper(child: AccountStatusPage()),
      bindings: [
        CountriesBindings(),
        LoginBindings(),
        AuthBindings(),
      ],
    ),
    GetPage<dynamic>(
      name: AppRoutes.verifyUser,
      page: () => const VerifyUserPage(),
      bindings: [
        AuthBindings(),
      ],
    ),
  ];
}
