import 'package:get/route_manager.dart';
import 'package:pendaftaran_app/core/route/routes/app_routes.dart';
import 'package:pendaftaran_app/modules/auth/bindings/auth_binding.dart';
import 'package:pendaftaran_app/modules/auth/views/dashboard_view.dart';
import 'package:pendaftaran_app/modules/auth/views/login_view.dart';
import 'package:pendaftaran_app/modules/auth/views/students_list_view.dart';
import 'package:pendaftaran_app/modules/home/views/home_view.dart';
import 'package:pendaftaran_app/modules/welcome/views/welcome_views.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const HomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const DashboardView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.students,
      page: () => const StudentsListView(),
      binding: AuthBinding(),
    ),
    // GetPage(
    //   name: AppRoutes.settings,
    //   page: () => const settingsView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.contact,
    //   page: () => const contactView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.terms,
    //   page: () => const termsView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.privacy,
    //   page: () => const privacyView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.help,
    //   page: () => const helpView(),
    //   binding: AuthBinding(),
    // ),
    // GetPage(
    //   name: AppRoutes.notfound,
    //   page: () => const notfoundView(),
    //   binding: AuthBinding(),
    // ),
  ];
}
