import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/utils/logger.dart';

class Utility {
  static void dismissKeyboard() {
    try {
      Get.focusScope?.unfocus();
    } catch (e) {
      Logger.instance.printError('dismissKeyboard error $e');
    } finally {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  static void showToast({required String? msg}) {
    if (msg?.isNotEmpty ?? false) {
      Get.showSnackbar(
        GetSnackBar(message: msg, duration: const Duration(seconds: 3)),
      );
    }
  }

  static DateTime findFirstDateOfTheWeek(DateTime dateTime) {
    return dateTime.subtract(Duration(days: dateTime.weekday - 1));
  }

  static DateTime findLastDateOfTheWeek(DateTime dateTime) {
    return dateTime.add(
      Duration(days: DateTime.daysPerWeek - dateTime.weekday),
    );
  }
}
