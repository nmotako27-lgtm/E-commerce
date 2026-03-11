import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _supabase = Supabase.instance.client;

  /// Picks an image using image_picker.
  /// This is handled in the UI now to get XFile directly for better platform support.
  @Deprecated('Use ImagePicker directly in UI for better platform support')
  Future<File?> pickImage() async {
    return null; 
  }

  /// Uploads an image to a Supabase bucket and returns the public URL.
  Future<String?> uploadImage(File file) async {
    try {
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String path = 'products/$fileName';

      await _supabase.storage.from('products').upload(
            path,
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final String publicUrl = _supabase.storage.from('products').getPublicUrl(path);
      return publicUrl;
    } on StorageException catch (e) {
      debugPrint('Supabase Storage Error: ${e.message}');
      throw 'Storage Error: ${e.message}. Make sure bucket "products" exists and is public.';
    } catch (e) {
      debugPrint('Supabase Upload Error: $e');
      throw 'Upload failed: $e';
    }
  }

  /// Uploads image bytes (for Web support)
  Future<String?> uploadImageBytes(Uint8List bytes, String name) async {
    try {
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}_$name';
      final String path = 'products/$fileName';

      await _supabase.storage.from('products').uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final String publicUrl = _supabase.storage.from('products').getPublicUrl(path);
      return publicUrl;
    } on StorageException catch (e) {
      debugPrint('Supabase Storage Error: ${e.message}');
      throw 'Storage Error: ${e.message}. Check "products" bucket.';
    } catch (e) {
      debugPrint('Supabase Upload Error: $e');
      throw 'Upload failed: $e';
    }
  }

  /// Uploads an avatar image for a user.
  Future<String?> uploadAvatar(Uint8List bytes, String userId) async {
    try {
      final String fileName = 'avatar_$userId.jpg';
      final String path = 'profiles/$fileName';

      // Use upsert: true to overwrite previous avatar
      await _supabase.storage.from('profiles').uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );

      final String publicUrl = _supabase.storage.from('profiles').getPublicUrl(path);
      return publicUrl;
    } on StorageException catch (e) {
      debugPrint('Supabase Avatar Storage Error: ${e.message}');
      throw 'Avatar Storage Error: ${e.message}. Check "profiles" bucket.';
    } catch (e) {
      debugPrint('Supabase Avatar Upload Error: $e');
      throw 'Avatar Upload failed: $e';
    }
  }
}
