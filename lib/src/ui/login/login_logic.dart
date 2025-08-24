import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/app_route/app_routes.dart';
import 'package:supabase_demo/base/app_base_controller.dart';
import 'package:supabase_demo/repository/api/api_service.dart';
import 'package:supabase_demo/repository/resp_model/login_resp.dart';
import 'package:supabase_demo/repository/supabase_api/api_methods.dart';
import 'package:supabase_demo/services/navigation_service.dart';
import 'package:supabase_demo/utils/logger.dart';
import 'package:supabase_demo/utils/shared_pre.dart';
import 'package:supabase_demo/utils/utility.dart';

class LoginLogic extends AppBaseController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool obscurePassword = true.obs;

  Future<void> onLoginTap() async {
    try {
      Utility.dismissKeyboard();
      if (formKey.currentState?.validate() ?? false) {
        setBusy = true;
        final resp = await ApiService.instance.post(
          ApiMethods.login,
          data: {
            'email': emailCtrl.text.trim(),
            'password': passwordCtrl.text.trim(),
          },
        );
        if (resp.statusCode == 200) {
          final loginResp = loginRespFromJson(jsonEncode(resp.data));
          if (loginResp.data != null) {
            await SharedPre.instance.setLoginUser(loginResp.data);
            NavigationService.instance.popAllAndPushName(AppRoutes.home);
          } else {
            Utility.showToast(msg: loginResp.message ?? AppStrings.loginFailed);
          }
        } else {
          Utility.showToast(msg: resp.statusMessage ?? AppStrings.somethingWentWrong);
        }
      }
    } catch (error) {
      Logger.instance.printError("${runtimeType.toString()} $error");
      Utility.showToast(msg: AppStrings.serverNotRespond);
    } finally {
      setBusy = false;
    }
  }

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }

  void onRegisterTap() {
    NavigationService.instance.navigateTo(AppRoutes.register);
  }
}
