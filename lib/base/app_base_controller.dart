import 'package:supabase_demo/base/network_controller.dart';
import 'package:get/get.dart';

class AppBaseController extends GetxController {
  final RxBool _setBusy = false.obs;

  void showToast({required String? msg}) {
    if (msg?.isNotEmpty ?? false) {
      Get.showSnackbar(
        GetSnackBar(
          message: msg,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  NetworkController get networkCtrl => Get.find<NetworkController>();

  bool get isBusy => _setBusy.value;

  set setBusy(bool value) {
    _setBusy.value = value;
  }
}
