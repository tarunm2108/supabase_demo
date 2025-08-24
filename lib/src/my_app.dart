import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/app_route/app_pages.dart';
import 'package:supabase_demo/app_route/app_routes.dart';
import 'package:supabase_demo/base/network_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      initialRoute: AppRoutes.splash,
      initialBinding: BindingsBuilder(() {
        Get.put(NetworkController(), permanent: true);
      }),
      getPages: AppPages.routes,
      locale: Get.deviceLocale,
      fallbackLocale: const Locale('en'),
    );
  }
}
