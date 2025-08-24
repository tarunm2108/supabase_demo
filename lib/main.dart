import 'package:get_storage/get_storage.dart';
import 'package:supabase_demo/services/supabase_helper.dart';
import 'package:supabase_demo/src/my_app.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await SupabaseHelper.instance.init();
  runApp(const MyApp());
}
