import 'package:cached_network_image/cached_network_image.dart';
import 'package:doc_care/features/chat/repo/message.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatScreen extends StatefulWidget {
  final Map<String, dynamic> room;
  const ChatScreen({super.key, required this.room});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final supabase = Supabase.instance.client;

  final TextEditingController _content = TextEditingController();
  final FocusNode _inputFocus = FocusNode();
  final ScrollController _listCtrl = ScrollController();

  bool _canSend = false;
  int _lastItemCount = 0;

  // ===== Helpers =====

  Stream<List<Map<String, dynamic>>> _messagesStream() {
    return supabase
        .from('messages')
        .stream(primaryKey: ['id']).eq('room_id', widget.room['id']);
  }

  DateTime _parseTs(dynamic v) {
    final fallback = DateTime.fromMillisecondsSinceEpoch(0);
    if (v == null) return fallback;
    if (v is DateTime) return v;
    if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
    if (v is String) return DateTime.tryParse(v)?.toLocal() ?? fallback;
    return fallback;
  }

  int _compareId(dynamic a, dynamic b) {
    final as = a?.toString() ?? '';
    final bs = b?.toString() ?? '';
    return as.compareTo(bs);
  }

  String _fmtTime(DateTime dt) => DateFormat('HH:mm').format(dt);

  bool _isNearBottom() {
    if (!_listCtrl.hasClients) return true;
    final d = _listCtrl.position.maxScrollExtent - _listCtrl.position.pixels;
    return d < 120;
  }

  void _scrollToBottom({bool animated = true}) {
    if (!_listCtrl.hasClients) return;
    final to = _listCtrl.position.maxScrollExtent;
    if (animated) {
      _listCtrl.animateTo(
        to,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      _listCtrl.jumpTo(to);
    }
  }

  Future<void> _send() async {
    final text = _content.text.trim();
    if (text.isEmpty) return;

    try {
      await Messagerepo().sendmessage(text, widget.room['id'].toString());
      _content.clear();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToBottom(animated: true);
      });
    } catch (_) {}
  }

  @override
  void initState() {
    super.initState();
    _content.addListener(() {
      final next = _content.text.trim().isNotEmpty;
      if (next != _canSend) setState(() => _canSend = next);
    });
  }

  @override
  void dispose() {
    _content.dispose();
    _inputFocus.dispose();
    _listCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myId = supabase.auth.currentUser?.id;
    final imageUrl = (widget.room['image'] ?? '') as String;
    final name = (widget.room['name'] ?? 'Unknown') as String;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: 0,
        title: Row(
          children: [
            const SizedBox(width: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: 32,
                height: 32,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => const Icon(Icons.person, size: 32),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                const Text('Online',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(Icons.phone, color: Colors.blue)),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<Map<String, dynamic>>>(
              stream: _messagesStream(),
              builder: (context, snap) {
                if (snap.hasError) return const SizedBox.shrink();

                final raw = snap.data ?? [];
                final List<Map<String, dynamic>> msgs =
                    raw.map((e) => Map<String, dynamic>.from(e)).toList();

                msgs.sort((a, b) {
                  final byTime = _parseTs(a['created_at'])
                      .compareTo(_parseTs(b['created_at']));
                  if (byTime != 0) return byTime;
                  return _compareId(a['id'], b['id']);
                });

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final newCount = msgs.length;
                  final gotNew = newCount > _lastItemCount;
                  if (gotNew && _isNearBottom())
                    _scrollToBottom(animated: true);
                  _lastItemCount = newCount;
                });

                if (msgs.isEmpty) {
                  return const Center(child: Text('ابدأ المحادثة'));
                }

                return ListView.builder(
                  reverse: true,
                  controller: _listCtrl,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  itemCount: msgs.length,
                  itemBuilder: (context, i) {
                    final m = msgs[i];
                    final isMe = m['sender_id'] == myId;
                    final text = (m['content'] ?? '').toString();
                    final ts = _parseTs(m['created_at']);

                    return Column(
                      crossAxisAlignment: isMe
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: isMe
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 9),
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.75,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isMe ? Colors.blue : const Color(0xFFF1F1F5),
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(16),
                                topRight: const Radius.circular(16),
                                bottomLeft: Radius.circular(isMe ? 16 : 6),
                                bottomRight: Radius.circular(isMe ? 6 : 16),
                              ),
                            ),
                            child: Text(
                              text,
                              style: TextStyle(
                                color: isMe ? Colors.white : Colors.black87,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: isMe ? 0 : 8,
                            right: isMe ? 8 : 0,
                            bottom: 2,
                          ),
                          child: Text(
                            _fmtTime(ts),
                            style: const TextStyle(
                                fontSize: 11, color: Colors.grey),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.photo_camera_outlined),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _content,
                      focusNode: _inputFocus,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        filled: true,
                        fillColor: const Color(0xFFF1EEF6),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _canSend ? _send : null,
                    borderRadius: BorderRadius.circular(24),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor:
                          _canSend ? Colors.blue : Colors.grey.shade300,
                      child: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
