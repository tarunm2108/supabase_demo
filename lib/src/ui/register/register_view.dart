import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/src/extensions/space_extension.dart';
import 'package:supabase_demo/src/widgets/app_button_widget.dart';
import 'package:supabase_demo/src/widgets/app_scaffold.dart';
import 'package:supabase_demo/src/widgets/app_text_button_widget.dart';
import 'package:supabase_demo/src/widgets/app_text_field_widget.dart';
import 'package:supabase_demo/utils/validator.dart';

import 'register_logic.dart';

class RegisterPage extends GetView<RegisterLogic> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AppScaffold(
        isBusy: controller.isBusy,
        appBar: AppBar(title: Text(AppStrings.register)),
        body: Center(
          child: Form(
            key: controller.formKey,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              shrinkWrap: true,
              children: [
                AppTextFieldWidget(
                  controller: controller.nameCtrl,
                  hintText: AppStrings.enterYourFullName,
                  inputType: TextInputType.name,
                  validator: Validator.instance.validFullName,
                ),
                16.toHeight, AppTextFieldWidget(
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
                      controller.obscurePassword.value = !controller.obscurePassword.value;
                    },
                    icon: controller.obscurePassword.value
                        ? const Icon(Icons.visibility)
                        : const Icon(Icons.visibility_off),
                    iconSize: 26,
                  ),
                ),
                24.toHeight,
                AppButtonWidget(
                  onPressed: () => controller.onRegisterTap(),
                  title: AppStrings.register,
                ),
                24.toHeight,
                AppTextButtonWidget(
                  onPressed: () => controller.goToLogin(),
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
