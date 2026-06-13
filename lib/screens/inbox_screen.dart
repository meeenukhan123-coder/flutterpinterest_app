import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../themes/app_theme.dart';

const Map<String, List<String>> _autoReplies = {
  'Sara Khan': [
    'Omg yes I love it too! 😍',
    "Your taste is *chef's kiss* 🍽️",
    'Can I repin this? It\'s gorgeous!',
    'Totally obsessed with your boards ✨',
  ],
  'Ayesha Malik': [
    'Thanks! I\'ll check it out 🙏',
    'Oh wow, that\'s so pretty!',
    'Sending you the link now 📎',
    'Love how you curate everything!',
  ],
  'Noor Fatima': [
    'Yes! So glad I found your profile 🌟',
    'Your pins are everything 💖',
    'I\'ve been looking for this vibe!',
    'Please never stop posting 🙌',
  ],
};

String _getAutoReply(String name, int msgCount) {
  final replies = _autoReplies[name] ?? ['Thanks! 😊', 'Love it! ✨', 'So nice! 🌸'];
  return replies[msgCount % replies.length];
}

// ─────────────────────────────────────────────────────────────
// InboxScreen
// ─────────────────────────────────────────────────────────────
class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {

  final List<Map<String, dynamic>> _messages = [
    {
      'name': 'Sara Khan',
      'msg': 'Love this aesthetic! 😍',
      'color': const Color(0xFFEDD6FF),
      'time': '10:30 AM',
      'unread': 2,
      'replyCount': 0,
      'history': [
        {'from': 'Sara Khan', 'text': 'Hey! I love your boards 😍', 'mine': false},
        {'from': 'me', 'text': 'Thank you so much! 🥰', 'mine': true},
        {'from': 'Sara Khan', 'text': 'Love this aesthetic! 😍', 'mine': false},
      ],
    },
    {
      'name': 'Ayesha Malik',
      'msg': 'Can you share the board link?',
      'color': const Color(0xFFFFD6E8),
      'time': 'Yesterday',
      'unread': 0,
      'replyCount': 0,
      'history': [
        {'from': 'Ayesha Malik', 'text': 'Hi! Your pins are amazing ✨', 'mine': false},
        {'from': 'me', 'text': 'Thank you Ayesha!', 'mine': true},
        {'from': 'Ayesha Malik', 'text': 'Can you share the board link?', 'mine': false},
      ],
    },
    {
      'name': 'Noor Fatima',
      'msg': 'Just followed your profile!',
      'color': const Color(0xFFD6FFF3),
      'time': 'Mon',
      'unread': 0,
      'replyCount': 0,
      'history': [
        {'from': 'Noor Fatima', 'text': 'Just followed your profile!', 'mine': false},
      ],
    },
  ];

  final List<Map<String, dynamic>> _updates = [
    {
      'title': 'Sofia Ahmed liked your Pin',
      'subtitle': 'Cozy cafe vibes',
      'time': '2 min ago',
      'color': const Color(0xFFFFD6C8),
      'icon': Icons.favorite_rounded,
      'detail': 'Sofia Ahmed liked your Pin "Cozy cafe vibes". Your pin has 12 likes now!',
      'read': false,
    },
    {
      'title': 'Your Pin is trending!',
      'subtitle': 'Golden hour',
      'time': '1 hr ago',
      'color': const Color(0xFFFFF3D6),
      'icon': Icons.trending_up_rounded,
      'detail': 'Your Pin "Golden hour" is trending in Aesthetic & Photography. Saved 48 times today!',
      'read': false,
    },
    {
      'title': 'Hira started following you',
      'subtitle': '320 pins • 5 boards',
      'time': '3 hrs ago',
      'color': const Color(0xFFD6E8FF),
      'icon': Icons.person_add_rounded,
      'detail': 'Hira is now following you. She has 320 pins and 5 boards.',
      'read': true,
    },
    {
      'title': 'Zara saved your Pin',
      'subtitle': 'Nature walk → Outdoor Vibes',
      'time': 'Yesterday',
      'color': const Color(0xFFD6FFE0),
      'icon': Icons.bookmark_rounded,
      'detail': 'Zara saved your Pin "Nature walk" to her board "Outdoor Vibes".',
      'read': true,
    },
    {
      'title': 'New idea pins for you',
      'subtitle': 'Based on Summer Dress Ideas',
      'time': '1d',
      'color': const Color(0xFFFFECD6),
      'icon': Icons.lightbulb_rounded,
      'detail': 'We found fresh pins related to Summer Dress Ideas just for you!',
      'read': true,
    },
  ];

  void _openChat(int index) {
    setState(() => _messages[index]['unread'] = 0);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _ChatScreen(
          name: _messages[index]['name'] as String,
          color: _messages[index]['color'] as Color,
          history: List<Map<String, dynamic>>.from(
            (_messages[index]['history'] as List)
                .map((e) => Map<String, dynamic>.from(e)),
          ),
          initialReplyCount: _messages[index]['replyCount'] as int,
          onNewMessage: (lastMsg, replyCount) {
            setState(() {
              _messages[index]['msg'] = lastMsg;
              _messages[index]['time'] = 'Just now';
              _messages[index]['replyCount'] = replyCount;
            });
          },
        ),
      ),
    );
  }

  void _openNotification(int index) {
    setState(() => _updates[index]['read'] = true);
    final item = _updates[index];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _NotificationDetailScreen(
          title: item['title'] as String,
          subtitle: item['subtitle'] as String,
          time: item['time'] as String,
          detail: item['detail'] as String,
          color: item['color'] as Color,
          icon: item['icon'] as IconData,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalUnread = _messages.fold<int>(
        0, (sum, m) => sum + (m['unread'] as int));
    final unreadUpdates =
        _updates.where((u) => !(u['read'] as bool)).length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Inbox',
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
        ),
        actions: [
          if (totalUnread > 0 || unreadUpdates > 0)
            Container(
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.primaryRed,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${totalUnread + unreadUpdates}',
                style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.black, size: 24),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        children: [
          // ═══════════════════════════════════════
          // MESSAGES SECTION
          // ═══════════════════════════════════════
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Messages',
                    style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.black)),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    children: [
                      Text('See all',
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.black54,
                              fontWeight: FontWeight.w500)),
                      const Icon(Icons.chevron_right_rounded,
                          color: Colors.black54, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Find people tile
          ListTile(
            onTap: () {},
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person_add_outlined,
                  color: Colors.black54, size: 24),
            ),
            title: Text('Find people to message',
                style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black)),
            subtitle: Text('Connect to start chatting',
                style: GoogleFonts.inter(
                    fontSize: 12, color: Colors.black45)),
          ),

          // Message tiles
          ..._messages.asMap().entries.map((e) {
            final i = e.key;
            final item = e.value;
            return _MessageTile(
              name: item['name'] as String,
              msg: item['msg'] as String,
              avatarColor: item['color'] as Color,
              time: item['time'] as String,
              unread: item['unread'] as int,
              onTap: () => _openChat(i),
            );
          }),

          const Divider(height: 24, indent: 16, endIndent: 16),

          // ═══════════════════════════════════════
          // UPDATES SECTION
          // ═══════════════════════════════════════
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text('Updates',
                style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
          ),

          ..._updates.asMap().entries.map((e) {
            final i = e.key;
            final item = e.value;
            return _UpdateTile(
              title: item['title'] as String,
              subtitle: item['subtitle'] as String,
              time: item['time'] as String,
              color: item['color'] as Color,
              icon: item['icon'] as IconData,
              isRead: item['read'] as bool,
              onTap: () => _openNotification(i),
            );
          }),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Message Tile
// ─────────────────────────────────────────────────────────────
class _MessageTile extends StatelessWidget {
  final String name, msg, time;
  final Color avatarColor;
  final int unread;
  final VoidCallback onTap;

  const _MessageTile({
    required this.name,
    required this.msg,
    required this.avatarColor,
    required this.time,
    required this.unread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Stack(
        children: [
          CircleAvatar(
            backgroundColor: avatarColor,
            radius: 26,
            child: Text(name[0],
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                    fontSize: 18)),
          ),
          if (unread > 0)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 18,
                height: 18,
                decoration: const BoxDecoration(
                    color: AppTheme.primaryRed, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: Text('$unread',
                    style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700)),
              ),
            ),
        ],
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name,
              style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black)),
          Text(time,
              style: GoogleFonts.inter(
                  fontSize: 11, color: Colors.black45)),
        ],
      ),
      subtitle: Text(msg,
          style: GoogleFonts.inter(
              fontSize: 13,
              color: unread > 0 ? Colors.black : Colors.black45,
              fontWeight:
              unread > 0 ? FontWeight.w500 : FontWeight.w400),
          overflow: TextOverflow.ellipsis),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Update Tile
// ─────────────────────────────────────────────────────────────
class _UpdateTile extends StatelessWidget {
  final String title, subtitle, time;
  final Color color;
  final IconData icon;
  final bool isRead;
  final VoidCallback onTap;

  const _UpdateTile({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
    required this.icon,
    required this.isRead,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon circle
            Stack(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                      color: color, shape: BoxShape.circle),
                  child: Icon(icon, color: Colors.black54, size: 24),
                ),
                if (!isRead)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                          color: AppTheme.primaryRed,
                          shape: BoxShape.circle),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: isRead
                              ? FontWeight.w400
                              : FontWeight.w600,
                          color: Colors.black)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(subtitle,
                            style: GoogleFonts.inter(
                                fontSize: 12, color: Colors.black45),
                            overflow: TextOverflow.ellipsis),
                      ),
                      Text(' · $time',
                          style: GoogleFonts.inter(
                              fontSize: 12, color: Colors.black38)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),
            const Icon(Icons.more_horiz_rounded,
                color: Colors.black45, size: 20),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Notification Detail Screen (full screen)
// ─────────────────────────────────────────────────────────────
class _NotificationDetailScreen extends StatelessWidget {
  final String title, subtitle, time, detail;
  final Color color;
  final IconData icon;

  const _NotificationDetailScreen({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.detail,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Notification',
            style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Big icon
            Container(
              width: 80,
              height: 80,
              decoration:
              BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.black54, size: 36),
            ),
            const SizedBox(height: 20),

            Text(title,
                style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black),
                textAlign: TextAlign.center),
            const SizedBox(height: 6),

            Text('$subtitle · $time',
                style: GoogleFonts.inter(
                    fontSize: 13, color: Colors.black45),
                textAlign: TextAlign.center),
            const SizedBox(height: 24),

            // Detail card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(detail,
                  style: GoogleFonts.inter(
                      fontSize: 15, height: 1.6, color: Colors.black87),
                  textAlign: TextAlign.center),
            ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryRed,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text('Got it',
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w700, fontSize: 15)),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Chat Screen
// ─────────────────────────────────────────────────────────────
class _ChatScreen extends StatefulWidget {
  final String name;
  final Color color;
  final List<Map<String, dynamic>> history;
  final int initialReplyCount;
  final void Function(String lastMsg, int replyCount) onNewMessage;

  const _ChatScreen({
    required this.name,
    required this.color,
    required this.history,
    required this.initialReplyCount,
    required this.onNewMessage,
  });

  @override
  State<_ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<_ChatScreen> {
  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Map<String, dynamic>> _messages;
  bool _isTyping = false;
  late int _replyCount;

  @override
  void initState() {
    super.initState();
    _messages = List.from(widget.history);
    _replyCount = widget.initialReplyCount;
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final text = _msgController.text.trim();
    if (text.isEmpty) return;

    setState(() => _messages.add({'from': 'me', 'text': text, 'mine': true}));
    _msgController.clear();
    widget.onNewMessage(text, _replyCount);
    _scrollToBottom();

    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _isTyping = true);
    _scrollToBottom();

    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;

    final reply = _getAutoReply(widget.name, _replyCount);
    _replyCount++;

    setState(() {
      _isTyping = false;
      _messages.add({'from': widget.name, 'text': reply, 'mine': false});
    });

    widget.onNewMessage(reply, _replyCount);
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: widget.color,
              radius: 18,
              child: Text(widget.name[0],
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      fontSize: 14)),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.name,
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black)),
                Row(children: [
                  Container(
                    width: 7, height: 7,
                    decoration: const BoxDecoration(
                        color: Colors.green, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 4),
                  Text('Active now',
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.green,
                          fontWeight: FontWeight.w500)),
                ]),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz_rounded, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _TypingIndicator(
                      color: widget.color, initial: widget.name[0]);
                }
                final msg = _messages[index];
                return _ChatBubble(
                  text: msg['text'] as String,
                  isMine: msg['mine'] as bool,
                  color: widget.color,
                  initial: widget.name[0],
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 28),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                  top: BorderSide(
                      color: Colors.black.withValues(alpha: 0.08))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: TextField(
                      controller: _msgController,
                      style: GoogleFonts.inter(
                          fontSize: 14, color: Colors.black),
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Send a message...',
                        hintStyle: GoogleFonts.inter(
                            color: Colors.black38, fontSize: 14),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _sendMessage,
                  child: Container(
                    width: 44, height: 44,
                    decoration: const BoxDecoration(
                        color: AppTheme.primaryRed,
                        shape: BoxShape.circle),
                    child: const Icon(Icons.send_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Typing Indicator
// ─────────────────────────────────────────────────────────────
class _TypingIndicator extends StatefulWidget {
  final Color color;
  final String initial;
  const _TypingIndicator({required this.color, required this.initial});

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _anims;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
        3,
            (i) => AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 400)));
    _anims = _controllers
        .map((c) => Tween<double>(begin: 0, end: -6).animate(
        CurvedAnimation(parent: c, curve: Curves.easeInOut)))
        .toList();
    for (int i = 0; i < 3; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted) _controllers[i].repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CircleAvatar(
            backgroundColor: widget.color,
            radius: 14,
            child: Text(widget.initial,
                style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87)),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                return AnimatedBuilder(
                  animation: _anims[i],
                  builder: (_, __) => Transform.translate(
                    offset: Offset(0, _anims[i].value),
                    child: Container(
                      width: 7, height: 7,
                      margin:
                      const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.38),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Chat Bubble
// ─────────────────────────────────────────────────────────────
class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isMine;
  final Color color;
  final String initial;

  const _ChatBubble({
    required this.text,
    required this.isMine,
    required this.color,
    required this.initial,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
        isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMine) ...[
            CircleAvatar(
              backgroundColor: color,
              radius: 14,
              child: Text(initial,
                  style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87)),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isMine
                    ? AppTheme.primaryRed
                    : const Color(0xFFF2F2F2),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isMine ? 18 : 4),
                  bottomRight: Radius.circular(isMine ? 4 : 18),
                ),
              ),
              child: Text(text,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: isMine ? Colors.white : Colors.black87,
                      height: 1.4)),
            ),
          ),
          if (isMine) const SizedBox(width: 4),
        ],
      ),
    );
  }
}