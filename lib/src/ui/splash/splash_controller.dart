import 'package:supabase_demo/app_route/app_routes.dart';
import 'package:supabase_demo/base/app_base_controller.dart';
import 'package:supabase_demo/services/navigation_service.dart';
import 'package:supabase_demo/utils/shared_pre.dart';

class SplashController extends AppBaseController {
  @override
  void onReady() {
    Future.delayed(const Duration(seconds: 2)).whenComplete(() {
      final user = SharedPre.instance.getLoginUser();
      if (user == null) {
        NavigationService.instance.popAllAndPushName(AppRoutes.login);
      } else {
        NavigationService.instance.popAllAndPushName(AppRoutes.home);
      }
    });
  }
}
