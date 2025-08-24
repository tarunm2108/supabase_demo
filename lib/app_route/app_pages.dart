import 'package:supabase_demo/app_route/app_routes.dart';
import 'package:supabase_demo/src/ui/home/home_binding.dart';
import 'package:supabase_demo/src/ui/home/home_view.dart';
import 'package:supabase_demo/src/ui/login/login_binding.dart';
import 'package:supabase_demo/src/ui/login/login_view.dart';
import 'package:supabase_demo/src/ui/register/register_binding.dart';
import 'package:supabase_demo/src/ui/register/register_view.dart';
import 'package:supabase_demo/src/ui/splash/splash_view.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
  ];
}
