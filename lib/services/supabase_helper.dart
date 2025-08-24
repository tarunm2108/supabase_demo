import 'package:supabase_demo/app_const/app_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseHelper {
  // Private constructor
  SupabaseHelper._internal();

  // The single instance
  static final SupabaseHelper _instance = SupabaseHelper._internal();

  // Getter to access the instance
  static SupabaseHelper get instance => _instance;

  // Supabase client reference
  late final SupabaseClient client;

  // Initialization method
  Future<void> init() async {
    final url = AppConfig.instance.url;
    final apiKey = AppConfig.instance.anonKey;
    await Supabase.initialize(
      url: url,
      anonKey: apiKey,
    );

    await Supabase.instance.client.auth.signInAnonymously();
    client = Supabase.instance.client;
  }
}