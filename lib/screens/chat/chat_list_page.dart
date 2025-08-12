import 'package:flutter/material.dart';
import 'chat_page.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  _ChatListPageState createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<ChatItem> allChats = [
    ChatItem(
      name: '🐼 Panda Chen',
      lastMessage: 'Hey, want to grab some bamboo? 🎋',
      time: DateTime.now().subtract(Duration(minutes: 30)),
      unreadCount: 2,
      avatar: '🐼',
      isOnline: true,
    ),
    ChatItem(
      name: '🐾 Mei Mei',
      lastMessage: 'Thanks for the bamboo snacks! 😋',
      time: DateTime.now().subtract(Duration(hours: 2)),
      unreadCount: 0,
      avatar: '🐾',
      isOnline: true,
    ),
    ChatItem(
      name: '🐨 Koala Mike',
      lastMessage: 'See you at the bamboo grove tomorrow 🎋',
      time: DateTime.now().subtract(Duration(days: 1)),
      unreadCount: 1,
      avatar: '🐨',
      isOnline: false,
    ),
    ChatItem(
      name: '🐻 Bear Sarah',
      lastMessage: 'The panda meet-up is at 3 PM 🐼',
      time: DateTime.now().subtract(Duration(days: 1)),
      unreadCount: 0,
      avatar: '🐻',
      isOnline: false,
    ),
    ChatItem(
      name: '🎋 Bamboo Squad',
      lastMessage: 'Panda Alice: Great bamboo harvest everyone! 🌿',
      time: DateTime.now().subtract(Duration(days: 2)),
      unreadCount: 5,
      avatar: '🎋',
      isOnline: true,
      isGroup: true,
    ),
    ChatItem(
      name: '🐼 Emma Paws',
      lastMessage: 'Can you send me the panda videos? 📹',
      time: DateTime.now().subtract(Duration(hours: 5)),
      unreadCount: 0,
      avatar: '🐾',
      isOnline: false,
    ),
    ChatItem(
      name: '🌿 Nature Team',
      lastMessage: 'Panda John: The bamboo deadline is next week 📅',
      time: DateTime.now().subtract(Duration(days: 3)),
      unreadCount: 3,
      avatar: '🌿',
      isOnline: true,
      isGroup: true,
    ),
  ];

  List<ChatItem> get filteredChats {
    if (_searchQuery.isEmpty) {
      return allChats;
    }
    return allChats
        .where(
          (chat) =>
              chat.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              chat.lastMessage.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ),
        )
        .toList();
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now 🕒';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m 🕐';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h 🕑';
    } else if (difference.inDays == 1) {
      return 'Yesterday 📅';
    } else {
      return '${difference.inDays}d 📆';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Row(
          children: [
            Text('🐼'),
            SizedBox(width: 8),
            Text(
              'Panda Chats',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
            ),
          ],
        ),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black87, Colors.grey[800]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: ChatSearchDelegate(allChats),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'new_group':
                  // Implement new panda group functionality
                  break;
                case 'settings':
                  // Implement panda settings functionality
                  break;
                case 'archived':
                  // Implement archived panda chats functionality
                  break;
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'new_group',
                child: Row(
                  children: [
                    Text('🎋', style: TextStyle(fontSize: 20)),
                    SizedBox(width: 12),
                    Text('New Bamboo Group'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'archived',
                child: Row(
                  children: [
                    Text('📦', style: TextStyle(fontSize: 20)),
                    SizedBox(width: 12),
                    Text('Archived Chats'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Text('⚙️', style: TextStyle(fontSize: 20)),
                    SizedBox(width: 12),
                    Text('Panda Settings'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Search Bar as a Sliver
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black87, Colors.grey[800]!],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: '🔍 Search panda chats...',
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear, color: Colors.grey[400]),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Online Pandas Section as a Sliver
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '🐼 Online Pandas',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: allChats
                          .where((chat) => chat.isOnline && !chat.isGroup)
                          .length,
                      itemBuilder: (context, index) {
                        final onlineChats = allChats
                            .where((chat) => chat.isOnline && !chat.isGroup)
                            .toList();
                        final chat = onlineChats[index];
                        return Container(
                          margin: EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.black87,
                                          Colors.grey[700]!,
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Text(
                                        chat.avatar,
                                        style: TextStyle(fontSize: 24),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Container(
                                      width: 18,
                                      height: 18,
                                      decoration: BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(
                                chat.name.split(' ')[chat.name.startsWith('🐼')
                                    ? 1
                                    : 0],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Chat List Section as a Sliver
          filteredChats.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('🐼', style: TextStyle(fontSize: 64)),
                        SizedBox(height: 16),
                        Text(
                          'No panda chats found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          'Try searching for bamboo friends! 🎋',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final chat = filteredChats[index];
                    return ChatListTile(
                      chat: chat,
                      formatTime: _formatTime,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatPage(
                              chatName: chat.name,
                              avatar: chat.avatar,
                            ),
                          ),
                        );
                      },
                    );
                  }, childCount: filteredChats.length),
                ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Colors.black87, Colors.grey[700]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            // Navigate to new panda chat
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Text('🐼', style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}

class ChatListTile extends StatelessWidget {
  final ChatItem chat;
  final String Function(DateTime) formatTime;
  final VoidCallback onTap;

  const ChatListTile({
    super.key,
    required this.chat,
    required this.formatTime,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: chat.isGroup
                          ? LinearGradient(
                              colors: [Colors.green[600]!, Colors.green[400]!],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : LinearGradient(
                              colors: [Colors.black87, Colors.grey[700]!],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(chat.avatar, style: TextStyle(fontSize: 24)),
                    ),
                  ),
                  if (chat.isOnline && !chat.isGroup)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            chat.name,
                            style: TextStyle(
                              fontWeight: chat.unreadCount > 0
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          formatTime(chat.time),
                          style: TextStyle(
                            fontSize: 12,
                            color: chat.unreadCount > 0
                                ? Colors.black87
                                : Colors.grey[600],
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            chat.lastMessage,
                            style: TextStyle(
                              color: chat.unreadCount > 0
                                  ? Colors.black87
                                  : Colors.grey[600],
                              fontSize: 14,
                              fontWeight: chat.unreadCount > 0
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (chat.unreadCount > 0) ...[
                          SizedBox(width: 8),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.black87, Colors.grey[700]!],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            constraints: BoxConstraints(minWidth: 20),
                            child: Text(
                              chat.unreadCount > 99
                                  ? '99+'
                                  : chat.unreadCount.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatItem {
  final String name;
  final String lastMessage;
  final DateTime time;
  final int unreadCount;
  final String avatar;
  final bool isOnline;
  final bool isGroup;

  ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.avatar,
    this.isOnline = false,
    this.isGroup = false,
  });
}

class ChatSearchDelegate extends SearchDelegate<String> {
  final List<ChatItem> chats;

  ChatSearchDelegate(this.chats);

  @override
  String get searchFieldLabel => '🔍 Search panda friends...';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = chats
        .where(
          (chat) =>
              chat.name.toLowerCase().contains(query.toLowerCase()) ||
              chat.lastMessage.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🐼', style: TextStyle(fontSize: 64)),
            SizedBox(height: 16),
            Text(
              'No pandas found',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            Text(
              'Try searching for bamboo! 🎋',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final chat = results[index];
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: chat.isGroup
                    ? LinearGradient(
                        colors: [Colors.green[600]!, Colors.green[400]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: [Colors.black87, Colors.grey[700]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
              ),
              child: Center(
                child: Text(chat.avatar, style: TextStyle(fontSize: 20)),
              ),
            ),
            title: Text(
              chat.name,
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(chat.lastMessage),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ChatPage(chatName: chat.name, avatar: chat.avatar),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
