import 'package:flutter/material.dart';

// You'll need to add these dependencies to your pubspec.yaml:
// emoji_picker_flutter: ^1.6.3
// shared_preferences: ^2.2.2

// For now, I'll create a simple emoji picker implementation
// In a real app, use the emoji_picker_flutter package

class ChatPage extends StatefulWidget {
  final String chatName;
  final String avatar;

  const ChatPage({super.key, required this.chatName, required this.avatar});

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showEmojiPicker = false;
  bool _isDarkTheme = false;

  List<Message> messages = [
    Message(
      text: "Hey there, bamboo buddy! How's your day going? 🐼",
      isMe: false,
      timestamp: DateTime.now().subtract(Duration(minutes: 30)),
    ),
    Message(
      text:
          "Panda-stic! Just munching on some virtual bamboo 🎋 How about you?",
      isMe: true,
      timestamp: DateTime.now().subtract(Duration(minutes: 28)),
    ),
    Message(
      text:
          "That sounds absolutely panda-some! I'm having a bear-y good day! 🐾",
      isMe: false,
      timestamp: DateTime.now().subtract(Duration(minutes: 25)),
    ),
    Message(
      text: "Are we still meeting at the bamboo grove tomorrow? 🎋🌿",
      isMe: false,
      timestamp: DateTime.now().subtract(Duration(minutes: 20)),
    ),
    Message(
      text: "Absolutely! I'll bring some extra bamboo snacks 🐼💚",
      isMe: true,
      timestamp: DateTime.now().subtract(Duration(minutes: 18)),
    ),
  ];

  // Panda and nature-themed emojis
  final List<String> _commonEmojis = [
    '🐼',
    '🐾',
    '🎋',
    '🌿',
    '🌱',
    '💚',
    '🖤',
    '🤍',
    '😊',
    '😂',
    '🥰',
    '😍',
    '🤔',
    '😎',
    '😴',
    '🤤',
    '😋',
    '❤️',
    '💕',
    '💖',
    '👍',
    '👎',
    '👌',
    '🙏',
    '💪',
    '🎉',
    '🔥',
    '🚀',
    '⭐',
    '🌟',
    '✨',
    '🎯',
    '📅',
    '⏰',
    '🎵',
    '🍃',
    '🌳',
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      messages.add(
        Message(
          text: _messageController.text.trim(),
          isMe: true,
          timestamp: DateTime.now(),
        ),
      );
    });

    _messageController.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _insertEmoji(String emoji) {
    final text = _messageController.text;
    final selection = _messageController.selection;
    final newText = text.replaceRange(selection.start, selection.end, emoji);
    _messageController.text = newText;
    _messageController.selection = TextSelection.fromPosition(
      TextPosition(offset: selection.start + emoji.length),
    );
  }

  void _toggleEmojiPicker() {
    setState(() {
      _showEmojiPicker = !_showEmojiPicker;
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkTheme = !_isDarkTheme;
    });
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${time.day}/${time.month}';
    }
  }

  // Panda-themed colors
  Color get _primaryColor =>
      _isDarkTheme ? Color(0xFF2E7D32) : Color(0xFF4CAF50); // Green for bamboo
  Color get _backgroundColor => _isDarkTheme
      ? Color(0xFF1B1B1B)
      : Color(0xFFF1F8E9); // Light bamboo green
  Color get _surfaceColor => _isDarkTheme ? Color(0xFF2D2D2D) : Colors.white;
  Color get _textColor => _isDarkTheme ? Colors.white : Colors.black87;
  Color get _subtitleColor =>
      _isDarkTheme ? Colors.grey[400]! : Colors.grey[600]!;
  Color get _pandaBlack => Color(0xFF212121);
  Color get _pandaWhite => Color(0xFFFAFAFA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(child: Text('🐼', style: TextStyle(fontSize: 20))),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.chatName} 🎋',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Munching bamboo online 🌿',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.videocam),
            onPressed: () {
              // Video call functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Starting panda video call! 🐼📹')),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.call),
            onPressed: () {
              // Voice call functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Calling your panda friend! 🐼📞')),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'theme':
                  _toggleTheme();
                  break;
                case 'wallpaper':
                  _showWallpaperOptions();
                  break;
                case 'clear':
                  _clearChat();
                  break;
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'theme',
                child: Row(
                  children: [
                    Icon(
                      _isDarkTheme ? Icons.light_mode : Icons.dark_mode,
                      color: Colors.grey[700],
                    ),
                    SizedBox(width: 12),
                    Text(_isDarkTheme ? 'Bright Bamboo' : 'Night Panda'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'wallpaper',
                child: Row(
                  children: [
                    Icon(Icons.wallpaper, color: Colors.grey[700]),
                    SizedBox(width: 12),
                    Text('Bamboo Backgrounds 🎋'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'clear',
                child: Row(
                  children: [
                    Icon(Icons.clear_all, color: Colors.grey[700]),
                    SizedBox(width: 12),
                    Text('Clear Panda Chat'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: _backgroundColor,
                // Subtle bamboo pattern could be added here
              ),
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];
                  return MessageBubble(
                    message: message,
                    formatTime: _formatTime,
                    isDarkTheme: _isDarkTheme,
                    primaryColor: _primaryColor,
                    pandaBlack: _pandaBlack,
                    pandaWhite: _pandaWhite,
                  );
                },
              ),
            ),
          ),

          // Emoji Picker
          if (_showEmojiPicker)
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: _surfaceColor,
                border: Border(
                  top: BorderSide(color: _primaryColor.withOpacity(0.3)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: _primaryColor.withOpacity(0.1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text('🐼', style: TextStyle(fontSize: 20)),
                            SizedBox(width: 8),
                            Text(
                              'Panda Emojis',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: _textColor,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: _subtitleColor),
                          onPressed: _toggleEmojiPicker,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 8,
                        childAspectRatio: 1,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                      ),
                      itemCount: _commonEmojis.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => _insertEmoji(_commonEmojis[index]),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.transparent,
                            ),
                            child: Center(
                              child: Text(
                                _commonEmojis[index],
                                style: TextStyle(fontSize: 28),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

          // Message Input
          Container(
            decoration: BoxDecoration(
              color: _surfaceColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.attach_file, color: _primaryColor),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Share some bamboo photos! 🎋📸'),
                        ),
                      );
                    },
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: _isDarkTheme
                            ? Colors.grey[700]
                            : Color(0xFFF1F8E9),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: _primaryColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _messageController,
                        style: TextStyle(color: _textColor),
                        decoration: InputDecoration(
                          hintText: 'Share some panda thoughts... 🐼',
                          hintStyle: TextStyle(color: _subtitleColor),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _showEmojiPicker
                                  ? Icons.keyboard
                                  : Icons.emoji_emotions,
                              color: _primaryColor,
                            ),
                            onPressed: _toggleEmojiPicker,
                          ),
                        ),
                        maxLines: null,
                        textCapitalization: TextCapitalization.sentences,
                        onSubmitted: (_) => _sendMessage(),
                        onTap: () {
                          if (_showEmojiPicker) {
                            setState(() {
                              _showEmojiPicker = false;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_primaryColor, Color(0xFF66BB6A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _primaryColor.withOpacity(0.3),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(Icons.send, color: Colors.white),
                      onPressed: _sendMessage,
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

  void _showWallpaperOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text('🎋', style: TextStyle(fontSize: 24)),
                SizedBox(width: 8),
                Text(
                  'Bamboo Backgrounds',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _textColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _wallpaperOption('Bamboo Forest', Color(0xFFE8F5E8), '🎋'),
                _wallpaperOption('Panda White', Color(0xFFFAFAFA), '🤍'),
                _wallpaperOption('Nature Green', Color(0xFFE0F2E0), '🌿'),
                _wallpaperOption('Mint Fresh', Color(0xFFE0F7FA), '🌱'),
                _wallpaperOption('Sunset Bamboo', Color(0xFFFFF3E0), '🌅'),
                _wallpaperOption('Night Forest', Color(0xFF263238), '🌙'),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _wallpaperOption(String name, Color color, String emoji) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$emoji $name background selected!')),
        );
      },
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _primaryColor.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: TextStyle(fontSize: 24)),
            SizedBox(height: 4),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: _textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Text('🐼', style: TextStyle(fontSize: 24)),
            SizedBox(width: 8),
            Text('Clear Panda Chat', style: TextStyle(color: _textColor)),
          ],
        ),
        content: Text(
          'Are you sure you want to clear all the panda conversations? 🎋',
          style: TextStyle(color: _textColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Keep Chatting',
              style: TextStyle(color: _primaryColor),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                messages.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Panda chat cleared! 🐼✨')),
              );
            },
            child: Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class Message {
  final String text;
  final bool isMe;
  final DateTime timestamp;

  Message({required this.text, required this.isMe, required this.timestamp});
}

class MessageBubble extends StatelessWidget {
  final Message message;
  final String Function(DateTime) formatTime;
  final bool isDarkTheme;
  final Color primaryColor;
  final Color pandaBlack;
  final Color pandaWhite;

  const MessageBubble({
    super.key,
    required this.message,
    required this.formatTime,
    required this.isDarkTheme,
    required this.primaryColor,
    required this.pandaBlack,
    required this.pandaWhite,
  });

  @override
  Widget build(BuildContext context) {
    Color bubbleColor;
    Color textColor;
    Color timeColor;

    if (message.isMe) {
      bubbleColor = primaryColor;
      textColor = Colors.white;
      timeColor = Colors.white70;
    } else {
      if (isDarkTheme) {
        bubbleColor = Color(0xFF2D2D2D);
        textColor = Colors.white;
        timeColor = Colors.grey[400]!;
      } else {
        bubbleColor = pandaWhite;
        textColor = pandaBlack;
        timeColor = Colors.grey[600]!;
      }
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: message.isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isMe) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(child: Text('🐼', style: TextStyle(fontSize: 18))),
            ),
            SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: message.isMe
                      ? Radius.circular(20)
                      : Radius.circular(4),
                  bottomRight: message.isMe
                      ? Radius.circular(4)
                      : Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDarkTheme ? 0.3 : 0.1),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    formatTime(message.timestamp),
                    style: TextStyle(color: timeColor, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          if (message.isMe) ...[
            SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, Color(0xFF66BB6A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.3),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(child: Text('🎋', style: TextStyle(fontSize: 16))),
            ),
          ],
        ],
      ),
    );
  }
}
