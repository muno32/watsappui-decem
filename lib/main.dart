import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// MAIN APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppHome(),
    );
  }
}

// HOME SCREEN
class WhatsAppHome extends StatelessWidget {
  const WhatsAppHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1014),

      // APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1014),
        elevation: 0,
        title: const Text(
          "WhatsApp",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.camera_alt_outlined,
              color: Colors.white, size: 30),
          SizedBox(width: 25),
          Icon(Icons.more_vert, color: Colors.white, size: 30),
          SizedBox(width: 15),
        ],
      ),

      // BODY
      body: Column(
        children: [

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: const Color(0xFF20272B),
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 20),
                  Icon(Icons.search,
                      color: Colors.grey, size: 30),
                  SizedBox(width: 20),
                  Text(
                    "Search University",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FILTER BUTTONS
          SizedBox(
            height: 65,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                FilterButton(title: "All"),
                FilterButton(title: "Unread 7"),
                FilterButton(title: "Favorites"),
                FilterButton(title: "Groups 3"),
                FilterButton(title: "university"),
                FilterButton(
                  title: "University",
                  selected: true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // CHAT 1
          const ChatItem(
            name: "Mohammed Abdul",
            message: "Asc . Mr Abdul .How are you? I hope you a...",
            time: "09:04",
            icon: Icons.person,
          ),

          // CHAT 2
          const ChatItem(
            name: "Group 7",
            message: "fatuma: how are you...",
            time: "Yesterday",
            icon: Icons.people,
          ),

          // CHAT 3
          const ChatItem(
            name: "semester 7...",
            message: "saynab: sedetihiin...",
            time: "10/26/26",
            icon: Icons.people,
            muted: true,
          ),

          // MANAGE UNIVERSITY
          Container(
            width: double.infinity,
            height: 85,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Color(0xFF20272B),
                ),
              ),
            ),
            child: const Text(
              "Manage University",
              style: TextStyle(
                color: Color(0xFF25D366),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // EMPTY SPACE BELOW
          const Expanded(
            child: SizedBox(),
          ),
        ],
      ),

      // FLOATING BUTTONS
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // AI BUTTON
          FloatingActionButton(
            heroTag: "ai",
            onPressed: () {},
            backgroundColor: const Color(0xFF20272B),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.purpleAccent,
              size: 30,
            ),
          ),

          const SizedBox(height: 25),

          // ADD BUTTON
          FloatingActionButton(
            heroTag: "add",
            onPressed: () {},
            backgroundColor: const Color(0xFF20C66B),
            child: const Icon(
              Icons.add_box,
              color: Colors.black,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}

// FILTER BUTTON WIDGET
class FilterButton extends StatelessWidget {
  final String title;
  final bool selected;

  const FilterButton({
    super.key,
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF064E3B)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: selected
              ? Colors.transparent
              : const Color(0xFF30383D),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.white : Colors.grey,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// CHAT ITEM WIDGET
class ChatItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final IconData icon;
  final bool muted;

  const ChatItem({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.icon,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),

      // PROFILE IMAGE
      leading: CircleAvatar(
        radius: 35,
        backgroundColor: const Color(0xFF174B45),
        child: Icon(
          icon,
          color: Colors.white,
          size: 35,
        ),
      ),

      // CHAT NAME
      title: Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      // MESSAGE
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          message,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      ),

      // TIME AND MUTE ICON
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          if (muted)
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Icon(
                Icons.notifications_off,
                color: Colors.grey,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}