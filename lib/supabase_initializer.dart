import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseInitializer {
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://pkgwdojvmyupmabdotdm.supabase.co',
      anonKey: 'sb_publishable_ncl4En256-pq8VRMSN72yQ_mk-vM0qH',
    );
  }
}
