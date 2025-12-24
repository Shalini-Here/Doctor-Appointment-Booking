import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8F7),
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Mark all read',
              style: TextStyle(
                color: Color(0xFF2AB562),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),     
          
        ],
      ),

      bottomNavigationBar: _bottomNav(),

      body: Column(
        children: [
   
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _sectionTitle("Today"),
                _notificationTile(
                  icon: Icons.event_available,
                  iconBg: const Color(0xFFE5F8EE),
                  iconColor: const Color(0xFF2AB562),
                  title: "Appointment Confirmed",
                  time: "2h ago",
                  message:
                      "Your check-up with Dr. Smith is confirmed for tomorrow at 10:00 AM.",
                  unread: true,
                ),
                _notificationTile(
                  icon: Icons.medication,
                  iconBg: Colors.blue.shade100,
                  iconColor: Colors.blue,
                  title: "Prescription Ready",
                  time: "5h ago",
                  message:
                      "Your refill request has been approved and is ready for pickup.",
                ),
                _sectionTitle("Yesterday"),
                _notificationTile(
                  icon: Icons.mail,
                  iconBg: Colors.orange.shade100,
                  iconColor: Colors.orange,
                  title: "New Message",
                  time: "1d ago",
                  message:
                      "Reception sent you a message regarding your insurance details.",
                ),
                _sectionTitle("Last Week"),
                _notificationTile(
                  icon: Icons.info_outline,
                  iconBg: Colors.grey.shade200,
                  iconColor: Colors.grey.shade700,
                  title: "System Update",
                  time: "5d ago",
                  message:
                      "We've updated our privacy policy to better protect your data.",
                ),
                _notificationTile(
                  icon: Icons.history,
                  iconBg: const Color(0xFFE5F8EE),
                  iconColor: const Color(0xFF2AB562),
                  title: "Appointment Completed",
                  time: "6d ago",
                  message: "How was your visit with Dr. Adams?",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


     

  // Widget _filterItem(String label, int index) {
  //   final isActive = selectedFilter == index;
  //   return Expanded(
  //     child: GestureDetector(
  //       onTap: () => setState(() => selectedFilter = index),
  //       child: Container(
  //         decoration: BoxDecoration(
  //           color: isActive ? Colors.white : Colors.transparent,
  //           borderRadius: BorderRadius.circular(10),
  //         ),
  //         alignment: Alignment.center,
  //         child: Text(
  //           label,
  //           style: TextStyle(
  //             fontSize: 12,
  //             fontWeight: FontWeight.w600,
  //             color: isActive ? Colors.black : Colors.grey,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1,
        ),
      ),
    );
  }

 

  Widget _notificationTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String time,
    required String message,
    bool unread = false,
  }) {
    return Stack(
      children: [
        InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: iconBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: iconColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                time,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            message,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
              ],
            ),
          ),
        ),
        if (unread)
          Positioned(
            right: 20,
            top: 22,
            child: Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF36E27B),
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
   
  

  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 2,
      selectedItemColor: const Color(0xFF36E27B),
      unselectedItemColor: Colors.grey,
        // onTap: (index) {
        //   if (index == 3 ) {
           
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(
        //         builder: (_) => const DoctorProfileScreen(),
        //       ),
        //     );
        //   }
        // },

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month),
          label: 'Calendar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Alerts',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
         BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'chats',
        ),
        

      ],
    );
  }

}