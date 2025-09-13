import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/core/routing/appRouter.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Homechat extends StatelessWidget {
  const Homechat({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;

    Stream<List<Map<String, dynamic>>> fetchdata() {
      try {
        final stream = supabase.from('rooms').stream(primaryKey: ['id']);
        return stream;
      } catch (e) {
        throw Exception('Rooms stream error: $e');
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: const [
            Icon(Icons.chat),
            SizedBox(width: 10),
            Text(
              'Chat',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: fetchdata(),
        builder: (context, res) {
          if (res.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (res.hasError) {
            return Center(
              child: Text('Error: ${res.error}'),
            );
          }

          final rooms = res.data ?? [];
          if (rooms.isEmpty) {
            return const Center(
              child: Text(
                'No Chats Available',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            );
          }

          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (context, index) {
              final room = rooms[index];

              final title = room['name']?.toString() ?? 'Unknown Room';
              final subtitle = room['last_message']?.toString();

              return ListTile(
                title: Text(title),
                leading: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: CachedNetworkImage(
                      imageUrl: room['image'],
                      width: 50,
                    )),
                subtitle: subtitle == null ? null : Text(subtitle),
                onTap: () {
                  context.push(Approuter.chatscreen, extra: room);
                },
              );
            },
          );
        },
      ),
    );
  }
}
