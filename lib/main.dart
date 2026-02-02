import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF075E54),
          brightness: Brightness.light,
        ),
      ),
      home: const WhatsAppHome(),
    );
  }
}

class Chat {
  final String name;
  final String message;
  final String time;
  final String? imageUrl;
  final int unreadCount;
  final bool isGroup;
  final bool isMuted;
  final bool isPinned;
  final bool isRead;
  final bool isDelivered;
  final bool isSent;
  final bool isTyping;

  Chat({
    required this.name,
    required this.message,
    required this.time,
    this.imageUrl,
    this.unreadCount = 0,
    this.isGroup = false,
    this.isMuted = false,
    this.isPinned = false,
    this.isRead = false,
    this.isDelivered = false,
    this.isSent = false,
    this.isTyping = false,
  });
}

class Status {
  final String name;
  final String time;
  final bool isSeen;
  final int statusCount;

  Status({
    required this.name,
    required this.time,
    this.isSeen = false,
    this.statusCount = 1,
  });
}

class Call {
  final String name;
  final String time;
  final bool isVideo;
  final bool isOutgoing;
  final bool isMissed;

  Call({
    required this.name,
    required this.time,
    this.isVideo = false,
    this.isOutgoing = true,
    this.isMissed = false,
  });
}

class WhatsAppHome extends StatefulWidget {
  const WhatsAppHome({super.key});

  @override
  State<WhatsAppHome> createState() => _WhatsAppHomeState();
}

class _WhatsAppHomeState extends State<WhatsAppHome>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  final List<Chat> chats = [
    Chat(
      name: 'Family Group',
      message: 'Mom: See you at dinner!',
      time: '10:30 AM',
      unreadCount: 5,
      isGroup: true,
      isPinned: true,
      isDelivered: true,
    ),
    Chat(
      name: 'John Doe',
      message: 'Can you send me the files?',
      time: '9:45 AM',
      unreadCount: 2,
      isRead: false,
      isSent: true,
    ),
    Chat(
      name: 'Sarah Smith',
      message: 'Typing...',
      time: '9:30 AM',
      isTyping: true,
      isRead: true,
      isDelivered: true,
    ),
    Chat(
      name: 'Work Team',
      message: 'Meeting rescheduled to 3 PM',
      time: 'Yesterday',
      isGroup: true,
      isMuted: true,
      isRead: true,
      isDelivered: true,
    ),
    Chat(
      name: 'Mike Johnson',
      message: 'Thanks for the help!',
      time: 'Yesterday',
      isRead: true,
      isDelivered: true,
    ),
    Chat(
      name: 'Alice Brown',
      message: 'Photo',
      time: 'Monday',
      isRead: true,
      isDelivered: true,
    ),
    Chat(
      name: 'Best Friends',
      message: 'Haha that was funny 😂',
      time: 'Monday',
      isGroup: true,
      unreadCount: 12,
      isRead: false,
    ),
    Chat(
      name: 'David Wilson',
      message: 'Call me when you are free',
      time: 'Sunday',
      isMuted: true,
      isRead: true,
      isDelivered: true,
    ),
  ];

  final List<Status> myStatus = [
    Status(name: 'My Status', time: 'Tap to add status update'),
  ];

  final List<Status> recentUpdates = [
    Status(name: 'John Doe', time: '10 minutes ago', statusCount: 3),
    Status(name: 'Sarah Smith', time: '25 minutes ago', statusCount: 1),
    Status(name: 'Mike Johnson', time: '1 hour ago', statusCount: 5),
  ];

  final List<Status> viewedUpdates = [
    Status(name: 'Alice Brown', time: '2 hours ago', isSeen: true),
    Status(
      name: 'David Wilson',
      time: '5 hours ago',
      isSeen: true,
      statusCount: 2,
    ),
    Status(name: 'Emma Davis', time: 'Yesterday', isSeen: true),
  ];

  final List<Call> calls = [
    Call(
      name: 'John Doe',
      time: 'Today, 10:30 AM',
      isVideo: true,
      isOutgoing: false,
    ),
    Call(
      name: 'Sarah Smith',
      time: 'Today, 9:15 AM',
      isVideo: false,
      isOutgoing: true,
    ),
    Call(
      name: 'Mike Johnson',
      time: 'Yesterday, 8:45 PM',
      isVideo: true,
      isOutgoing: false,
      isMissed: true,
    ),
    Call(
      name: 'Family Group',
      time: 'Yesterday, 6:30 PM',
      isVideo: true,
      isOutgoing: true,
    ),
    Call(
      name: 'Alice Brown',
      time: 'Monday, 4:20 PM',
      isVideo: false,
      isOutgoing: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xFF075E54),
          elevation: 0,
          title: const Text(
            'WhatsApp',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 14,
            ),
            tabs: [
              const Tab(text: 'CHATS'),
              const Tab(text: 'UPDATES'),
              const Tab(text: 'CALLS'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [_buildChatsTab(), _buildUpdatesTab(), _buildCallsTab()],
        ),
        floatingActionButton: _buildFAB(),
      ),
    );
  }

  Widget _buildFAB() {
    IconData icon;
    Color bgColor = const Color(0xFF25D366);

    switch (_selectedIndex) {
      case 0:
        icon = Icons.message;
        break;
      case 1:
        icon = Icons.camera_alt;
        break;
      case 2:
        icon = Icons.add_call;
        break;
      default:
        icon = Icons.message;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (_selectedIndex == 1)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: FloatingActionButton.small(
              onPressed: () {},
              backgroundColor: Colors.grey.shade200,
              elevation: 2,
              child: const Icon(Icons.edit, color: Color(0xFF075E54)),
            ),
          ),
        FloatingActionButton(
          onPressed: () {},
          backgroundColor: bgColor,
          elevation: 4,
          child: Icon(icon, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildChatsTab() {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return _buildChatTile(chat);
      },
    );
  }

  Widget _buildChatTile(Chat chat) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            // Avatar
            Stack(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: chat.imageUrl != null
                      ? NetworkImage(chat.imageUrl!)
                      : null,
                  child: chat.imageUrl == null
                      ? Text(
                          chat.name.split(' ').map((n) => n[0]).take(2).join(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        )
                      : null,
                ),
                if (chat.isGroup)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.group,
                        size: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            // Content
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
                            fontSize: 16,
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.bold
                                : FontWeight.w500,
                            color: Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: chat.unreadCount > 0
                              ? const Color(0xFF25D366)
                              : Colors.grey.shade600,
                          fontWeight: chat.unreadCount > 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (chat.isTyping)
                        Text(
                          'typing...',
                          style: TextStyle(
                            fontSize: 14,
                            color: const Color(0xFF25D366),
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      else ...[
                        if (chat.isSent || chat.isDelivered || chat.isRead)
                          Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Icon(
                              chat.isRead
                                  ? Icons.done_all
                                  : chat.isDelivered
                                  ? Icons.done_all
                                  : Icons.done,
                              size: 16,
                              color: chat.isRead
                                  ? Colors.blue.shade400
                                  : Colors.grey.shade500,
                            ),
                          ),
                        Expanded(
                          child: Text(
                            chat.message,
                            style: TextStyle(
                              fontSize: 14,
                              color: chat.unreadCount > 0
                                  ? Colors.grey.shade800
                                  : Colors.grey.shade600,
                              fontWeight: chat.unreadCount > 0
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        if (chat.isMuted)
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Icon(
                              Icons.volume_off,
                              size: 16,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        if (chat.unreadCount > 0)
                          Container(
                            margin: const EdgeInsets.only(left: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF25D366),
                              borderRadius: BorderRadius.circular(12),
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
                        if (chat.isPinned && chat.unreadCount == 0)
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Icon(
                              Icons.push_pin,
                              size: 16,
                              color: Colors.grey.shade500,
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
    );
  }

  Widget _buildUpdatesTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // My Status
          _buildStatusSection('Status', []),
          ListTile(
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey.shade300,
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF25D366),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.add, size: 14, color: Colors.white),
                  ),
                ),
              ],
            ),
            title: const Text(
              'My Status',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Tap to add status update',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ),
          const Divider(height: 1),
          // Recent Updates
          if (recentUpdates.isNotEmpty) ...[
            _buildStatusSection('Recent updates', recentUpdates),
            ...recentUpdates.map((status) => _buildStatusTile(status)),
          ],
          // Viewed Updates
          if (viewedUpdates.isNotEmpty) ...[
            _buildStatusSection('Viewed updates', viewedUpdates),
            ...viewedUpdates.map((status) => _buildStatusTile(status)),
          ],
          // Channels Section
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Channels',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Icon(Icons.add, color: Colors.grey.shade600),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Stay updated on topics that matter to you. Find channels to follow below.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey.shade300,
                        child: Icon(
                          Icons.newspaper,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Channel ${index + 1}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(80, 28),
                          padding: EdgeInsets.zero,
                          side: const BorderSide(color: Color(0xFF25D366)),
                        ),
                        child: const Text(
                          'Follow',
                          style: TextStyle(
                            color: Color(0xFF25D366),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildStatusSection(String title, List<Status> statuses) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildStatusTile(Status status) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: status.isSeen
                ? Colors.grey.shade400
                : const Color(0xFF25D366),
            width: 2,
          ),
        ),
        child: CircleAvatar(
          radius: 26,
          backgroundColor: Colors.grey.shade300,
          child: Text(
            status.name[0],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      title: Text(
        status.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        status.time,
        style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
      ),
    );
  }

  Widget _buildCallsTab() {
    return ListView.builder(
      itemCount: calls.length,
      itemBuilder: (context, index) {
        final call = calls[index];
        return _buildCallTile(call);
      },
    );
  }

  Widget _buildCallTile(Call call) {
    IconData callIcon;
    Color callColor;

    if (call.isMissed) {
      callIcon = call.isOutgoing ? Icons.call_made : Icons.call_received;
      callColor = Colors.red;
    } else {
      callIcon = call.isOutgoing ? Icons.call_made : Icons.call_received;
      callColor = const Color(0xFF25D366);
    }

    return ListTile(
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: Colors.grey.shade300,
        child: Text(
          call.name[0],
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      title: Text(
        call.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Row(
        children: [
          Icon(callIcon, size: 16, color: callColor),
          const SizedBox(width: 4),
          Text(call.time, style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
      trailing: IconButton(
        icon: Icon(
          call.isVideo ? Icons.videocam : Icons.call,
          color: const Color(0xFF075E54),
        ),
        onPressed: () {},
      ),
    );
  }
}