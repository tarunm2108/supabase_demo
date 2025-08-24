import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/src/extensions/space_extension.dart';
import 'package:supabase_demo/src/widgets/app_button_widget.dart';
import 'package:supabase_demo/src/widgets/app_scaffold.dart';
import 'package:supabase_demo/src/widgets/app_text_button_widget.dart';
import 'package:supabase_demo/src/widgets/app_text_field_widget.dart';
import 'package:supabase_demo/utils/validator.dart';

import 'login_logic.dart';

class LoginPage extends GetView<LoginLogic> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AppScaffold(
        isBusy: controller.isBusy,
        appBar: AppBar(title: Text(AppStrings.login)),
        body: Center(
          child: Form(
            key: controller.formKey,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              shrinkWrap: true,
              children: [
                AppTextFieldWidget(
                  controller: controller.emailCtrl,
                  hintText: AppStrings.enterYourEmail,
                  inputType: TextInputType.emailAddress,
                  validator: Validator.instance.validEmail,
                ),
                16.toHeight,
                AppTextFieldWidget(
                  controller: controller.passwordCtrl,
                  hintText: AppStrings.enterYourPassword,
                  obscureText: controller.obscurePassword.value,
                  validator: Validator.instance.validField,
                  suffix: IconButton(
                    onPressed: () {
                      controller.obscurePassword.value =
                      !controller.obscurePassword.value;
                    },
                    icon: controller.obscurePassword.value
                        ? const Icon(Icons.visibility)
                        : const Icon(Icons.visibility_off),
                    iconSize: 26,
                  ),
                ),
                24.toHeight,
                AppButtonWidget(
                  onPressed: () => controller.onLoginTap(),
                  title: AppStrings.login,
                ),
                24.toHeight,
                AppTextButtonWidget(
                  onPressed: () => controller.onRegisterTap(),
                  title: AppStrings.doNotHaveAnAccount,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
