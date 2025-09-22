import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppApp());
}

class WhatsAppApp extends StatelessWidget {
  const WhatsAppApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp',
      theme: ThemeData(
        primaryColor: const Color(0xFF075E54),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFF128C7E),
        ),
        useMaterial3: true,
      ),
      home: const WhatsAppHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Data Models
class Chat {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isMuted;
  final bool isFavourite;
  final bool isGroup;
  final String? avatarUrl;

  Chat({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    this.isMuted = false,
    this.isFavourite = false,
    this.isGroup = false,
    this.avatarUrl,
  });
}

class Call {
  final String name;
  final String time;
  final CallType type;
  final bool isVideo;
  final String? avatarUrl;

  Call({
    required this.name,
    required this.time,
    required this.type,
    required this.isVideo,
    this.avatarUrl,
  });
}

enum CallType { incoming, outgoing, missed }

// Sample Data
List<Chat> chats = [
  Chat(
    name: 'Micheal',
    lastMessage: 'How are you doing?',
    time: '9:15 AM',
    unreadCount: 2,
    isFavourite: true,
  ),
  Chat(
    name: 'John school',
    lastMessage: 'can we do the sch stuff on wednesday?',
    time: '8:15 AM',
    unreadCount: 0,
    // isMuted: true,
  ),
  Chat(
    name: 'Ali ben',
    lastMessage: 'Longest time ',
    time: '11:45 AM',
    unreadCount: 3,
    isFavourite: true,
  ),
  Chat(
    name: 'Bob Bright',
    lastMessage: 'Ask James For The Cord',
    time: '10:30 AM',
    unreadCount: 0,
  ),
  Chat(
    name: 'Eva Mary',
    lastMessage: 'How Is Bright Doing?',
    time: 'Monday',
    unreadCount: 1,
    isMuted: true,
  ),
  Chat(
    name: 'Family Group',
    lastMessage: 'chief: Happy Birthday! 🎉',
    time: 'Sunday',
    unreadCount: 5,
    isGroup: true,
  ),
  Chat(
    name: 'Work Team',
    lastMessage: 'Mike: The files have been uploaded',
    time: 'Sunday',
    unreadCount: 0,
    isGroup: true,
    isMuted: true,
  ),
  Chat(
    name: 'College Friends',
    lastMessage: 'David: Let\'s catch up soon',
    time: 'Saturday',
    unreadCount: 12,
    isGroup: true,
  ),
];

List<Call> calls = [
  Call(
    name: 'John Doe',
    time: 'Today, 10:30 AM',
    type: CallType.incoming,
    isVideo: false,
  ),
  Call(
    name: 'Jane Smith',
    time: 'Yesterday, 2:15 PM',
    type: CallType.outgoing,
    isVideo: true,
  ),
  Call(
    name: 'Alice Johnson',
    time: 'Yesterday, 11:45 AM',
    type: CallType.missed,
    isVideo: false,
  ),
  Call(
    name: 'Bob Williams',
    time: 'March 15, 9:30 AM',
    type: CallType.incoming,
    isVideo: true,
  ),
];

class WhatsAppHome extends StatefulWidget {
  const WhatsAppHome({super.key});

  @override
  State<WhatsAppHome> createState() => _WhatsAppHomeState();
}

class _WhatsAppHomeState extends State<WhatsAppHome> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ChatsScreen(),
    const UpdatesScreen(),
    const CommunitiesScreen(),
    const CallsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp'),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return {'New group', 'New broadcast', 'Linked devices', 'Starred messages', 'Settings'}
                  .map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).primaryColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.update),
            label: 'Updates',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Communities',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Calls',
          ),
        ],
      ),
    );
  }

  Widget? _buildFloatingActionButton() {
    switch (_currentIndex) {
      case 0: // Chats
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF25D366),
          child: const Icon(Icons.chat, color: Colors.white),
        );
      case 1: // Updates
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF25D366),
          child: const Icon(Icons.edit, color: Colors.white),
        );
      case 2: // Communities
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF25D366),
          child: const Icon(Icons.add, color: Colors.white),
        );
      case 3: // Calls
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF25D366),
          child: const Icon(Icons.add_call, color: Colors.white),
        );
      default:
        return null;
    }
  }
}

// Chats Screen with Search and Tabs
class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredChats = chats.where((chat) {
      return chat.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          chat.lastMessage.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              filled: true,
              fillColor: Colors.grey[200],
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: 'Search...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
        ),
        // Tabs
        Container(
          color: Colors.white,
          child: TabBar(
            controller: _tabController,
            indicatorColor: Theme.of(context).primaryColor,
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: 'All'),
              Tab(text: 'Unread'),
              Tab(text: 'Favourite'),
              Tab(text: 'Groups'),
            ],
          ),
        ),
        const SizedBox(height: 4),
        // Chat List based on selected tab
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // All Chats
              _buildChatList(filteredChats),

              // Unread Chats
              _buildChatList(filteredChats.where((chat) => chat.unreadCount > 0).toList()),

              // Favourite Chats
              _buildChatList(filteredChats.where((chat) => chat.isFavourite).toList()),

              // Group Chats
              _buildChatList(filteredChats.where((chat) => chat.isGroup).toList()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChatList(List<Chat> chatList) {
    if (chatList.isEmpty) {
      return Center(
        child: Text(
          'No chats found',
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return ListView.builder(
      itemCount: chatList.length,
      itemBuilder: (context, index) {
        final chat = chatList[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey[300],
            backgroundImage: chat.avatarUrl != null ? NetworkImage(chat.avatarUrl!) : null,
            child: chat.avatarUrl == null ? const Icon(Icons.person, color: Colors.white) : null,
          ),
          title: Text(
            chat.name,
            style: TextStyle(
              fontWeight: chat.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          subtitle: Row(
            children: [
              if (chat.isMuted) const Icon(Icons.volume_off, size: 16),
              if (chat.isMuted) const SizedBox(width: 4),
              Expanded(
                child: Text(
                  chat.lastMessage,
                  style: TextStyle(
                    fontWeight: chat.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                chat.time,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              if (chat.unreadCount > 0)
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFF25D366),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    chat.unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          onTap: () {
            // Navigate to chat screen
          },
        );
      },
    );
  }
}

// Updates Screen
class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status section
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Status',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              SizedBox(width: 16),
              StatusCircle(
                name: 'My status',
                isMe: true,
              ),
              StatusCircle(
                name: 'John',
                seen: false,
              ),
              StatusCircle(
                name: 'Sarah',
                seen: true,
              ),
              StatusCircle(
                name: 'Mike',
                seen: false,
              ),
              StatusCircle(
                name: 'Emma',
                seen: true,
              ),
            ],
          ),
        ),
        const Divider(),
        // Channels section
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Channels',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        ListTile(
          leading: Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.orange,
            ),
            child: const Icon(Icons.people, color: Colors.white),
          ),
          title: const Text('WhatsApp Updates'),
          subtitle: const Text('Official announcements'),
          trailing: Text(
            '1 new',
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.purple,
            child: Icon(Icons.favorite, color: Colors.white),
          ),
          title: Text('Love & Relationships'),
          subtitle: Text('Find your perfect match'),
        ),
      ],
    );
  }
}

// Communities Screen
class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.groups, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            'Stay connected with your communities',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Easily organize related groups and send announcements.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text('New community', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// Calls Screen
class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey[300],
            backgroundImage: call.avatarUrl != null ? NetworkImage(call.avatarUrl!) : null,
            child: call.avatarUrl == null ? const Icon(Icons.person, color: Colors.white) : null,
          ),
          title: Text(call.name),
          subtitle: Row(
            children: [
              Icon(
                call.type == CallType.incoming ? Icons.call_received : Icons.call_made,
                size: 16,
                color: call.type == CallType.missed ? Colors.red : Colors.grey,
              ),
              const SizedBox(width: 4),
              Text(
                call.time,
                style: TextStyle(
                  color: call.type == CallType.missed ? Colors.red : Colors.grey,
                ),
              ),
            ],
          ),
          trailing: Icon(
            call.isVideo ? Icons.videocam : Icons.call,
            color: Theme.of(context).primaryColor,
          ),
          onTap: () {},
        );
      },
    );
  }
}

// Status Circle Widget
class StatusCircle extends StatelessWidget {
  final String name;
  final bool isMe;
  final bool seen;

  const StatusCircle({
    super.key,
    required this.name,
    this.isMe = false,
    this.seen = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: seen ? Colors.grey : const Color(0xFF25D366),
                    width: 3,
                  ),
                ),
                child: CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, color: Colors.white),
                ),
              ),
              if (isMe)
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 10,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Color(0xFF25D366),
                      child: Icon(Icons.add, size: 14, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}