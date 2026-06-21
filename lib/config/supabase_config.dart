/// Supabase project credentials.
///
/// The publishable key is safe to ship in a client app (it only allows what
/// your Row Level Security policies allow). For this student demo, RLS is
/// disabled on the tables — see supabase_setup.sql.
class SupabaseConfig {
  static const String url = 'https://bfafhbxyyelaarifklsk.supabase.co';

  // New-style publishable key (replaces the old anon key).
  static const String publishableKey =
      'sb_publishable_Q5bLe8yb7PB45kgKScPQKA_kpivv0W5';
}
