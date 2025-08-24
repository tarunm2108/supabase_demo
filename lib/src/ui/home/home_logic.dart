import 'package:get/get.dart';
import 'package:supabase_demo/app_route/app_routes.dart';
import 'package:supabase_demo/services/navigation_service.dart';
import 'package:supabase_demo/utils/shared_pre.dart';

class HomeLogic extends GetxController {
  Future<void> onLogoutTap() async {
    await SharedPre.instance.clearAll();
    NavigationService.instance.popAllAndPushName(AppRoutes.login);
  }
}
