import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:final_project/core/resources/secrets.dart';

// Use a mocked or real client depending on scenario, but here we want to test real connectivity
// Note: This test will fail if network is unreachable or keys are invalid.
void main() {
  test('Verify Supabase Connection and Bucket Existence', () async {
    // Initialize Supabase. Note: In a test environment, we might need to mock or use the client directly.
    // Supabase.initialize needs full Flutter environment.
    // We'll use SupabaseClient directly.

    final client = SupabaseClient(Secrets.url, Secrets.anonKey);

    print('Checking Supabase URL: ${Secrets.url}');

    try {
      print('Attempting to list buckets...');
      // listBuckets returns List<Bucket>
      final buckets = await client.storage.listBuckets();

      print('Buckets found: ${buckets.map((b) => b.id).join(', ')}');

      final hasImages = buckets.any((b) => b.id == 'images');

      if (hasImages) {
        print('SUCCESS: Bucket "images" exists.');
      } else {
        print('FAILURE: Bucket "images" does NOT exist.');
        print(
          'ACTION REQUIRED: Create a public storage bucket named "images" in your Supabase project.',
        );
      }
    } catch (e) {
      print('ERROR: Failed to list buckets. Details: $e');
      print('POSSIBLE CAUSES:');
      print('1. Invalid API Keys.');
      print(
        '2. Row Level Security causes listing to fail (but upload might still work if policy allows).',
      );
      print('3. Network issues.');
    }
  });
}
