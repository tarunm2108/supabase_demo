import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/base/app_base_controller.dart';
import 'package:supabase_demo/repository/api/api_service.dart';
import 'package:supabase_demo/repository/supabase_api/api_methods.dart';
import 'package:supabase_demo/services/navigation_service.dart';
import 'package:supabase_demo/utils/logger.dart';
import 'package:supabase_demo/utils/utility.dart';

class RegisterLogic extends AppBaseController {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool obscurePassword = true.obs;

  void goToLogin() {
    NavigationService.instance.pop();
  }

  Future<void> onRegisterTap() async {
    try {
      Utility.dismissKeyboard();
      if (formKey.currentState?.validate() ?? false) {
        setBusy = true;
        final res = await ApiService.instance.post(
          ApiMethods.register,
          data: {
            'email': emailCtrl.text.trim(),
            'password': passwordCtrl.text.trim(),
            'role': 1,
            'profile_url': null,
            'full_name': nameCtrl.text.trim(),
          },
        );
        if (res.statusCode == 200) {
          NavigationService.instance.pop();
          Utility.showToast(msg: res.data["message"] ?? "Registered Successfully");
        } else {
          Utility.showToast(
            msg: res.statusMessage ?? AppStrings.somethingWentWrong,
          );
        }
      }
    } catch (error) {
      Logger.instance.printError("${runtimeType.toString()} $error");
      Utility.showToast(msg: AppStrings.serverNotRespond);
    } finally {
      setBusy = false;
    }
  }
}
