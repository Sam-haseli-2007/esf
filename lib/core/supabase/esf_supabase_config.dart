class EsfSupabaseConfig {
  EsfSupabaseConfig._();

  static const String projectRef = 'mqgrddwzfislexaznoeh';
  static const String supabaseUrl = 'https://mqgrddwzfislexaznoeh.supabase.co';
  static const String publishableKey =
      'sb_publishable_MYpNbNDDg-RMB4_Rc9PqoA_jeW13T87';

  static String restUrl(String table, [String query = '']) {
    final cleanQuery = query.startsWith('?')
        ? query
        : (query.isEmpty ? '' : '?$query');
    return '$supabaseUrl/rest/v1/$table$cleanQuery';
  }

  static Map<String, String> get headers => {
        'apikey': publishableKey,
        'Authorization': 'Bearer $publishableKey',
        'Content-Type': 'application/json',
        'Prefer': 'return=representation',
      };
}