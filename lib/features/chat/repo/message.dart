import 'package:supabase_flutter/supabase_flutter.dart';

class Messagerepo {
  final supabase = Supabase.instance.client;
  sendmessage(String content, String room_id) async {
    await supabase.from('messages').upsert({
      'sender_id': supabase.auth.currentUser!.id,
      'content': content,
      'room_id': room_id,
      'created_at': DateTime.now().toString()
    });
  }
}
