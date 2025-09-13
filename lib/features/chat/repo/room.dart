import 'package:supabase_flutter/supabase_flutter.dart';

class Roomrepo {
  final supabase = Supabase.instance.client;

  /// يرجّع نفس الغرفة بين المستخدم الحالي والطبيب
  Future<Map<String, dynamic>> getOrCreateRoom({
    required String myId,
    required String otherId,
    required String name, // اسم الطبيب للعرض في الهيدر
    required String image, // صورة الطبيب
  }) async {
    // هوية غرفة ثابتة من الـ IDs (تضمن نفس الروم دائمًا)
    final ids = [myId, otherId]..sort();
    final roomId = '${ids[0]}-${ids[1]}';

    // 1) جرّب تجيب الغرفة إن كانت موجودة
    final existing = await supabase
        .from('rooms')
        .select()
        .eq('id', roomId)
        .maybeSingle(); // ترجع null لو مش موجود

    if (existing != null) {
      return Map<String, dynamic>.from(existing);
    }

    // 2) مش موجودة → أنشئها وارجع الصف المُنشأ
    final inserted = await supabase
        .from('rooms')
        .upsert({
          'id': roomId,
          'members': ids, // تأكّد أن العمود نوعه text[]
          'name': name,
          'image': image,
        })
        .select()
        .single(); // مهم: عشان ترجع الصف

    return Map<String, dynamic>.from(inserted);
  }
}
