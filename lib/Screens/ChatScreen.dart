import 'package:flutter/material.dart';
class PatientEnquiries extends StatefulWidget {
  const PatientEnquiries({super.key});

  @override
  State<PatientEnquiries> createState() => _PatientEnquiriesState();
}

class _PatientEnquiriesState extends State<PatientEnquiries> {
  String selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B0B0B), Color(0xFF122017)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF38E07B).withOpacity(0.2),
                                  width: 2,
                                ),
                                image: const DecorationImage(
                                  image: AssetImage('assets/image/boy.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF38E07B),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFF122017),
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Patient Enquiries',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  children: const [
                    EnquiryCard(
                      name: 'Dr.Sarah Smith ',
                      imagepath: 'assets/image/reena.jpg',
                      time: '10:42 AM',
                      tag: 'Urgent',
                      tagColor: Colors.red,
                      subtitle: 'Fever recurring',
                      isUnread: true,
                      isUrgent: true,
                      message:
                          "I'm experiencing a high fever again after taking the medication...",
                      
                    ),
                    SizedBox(height: 8),
                    EnquiryCard(
                      name: 'Dr.John Doe',
                      imagepath: 'assets/image/doctor2.jpg',
                      time: 'Yesterday',
                      tag: 'Refill',
                      tagColor: Color(0xFF38E07B),
                      subtitle: 'Prescription Request',
                       isUnread: true,
                      isUrgent: false,
                      message:
                          'Hi Doctor, the pharmacy says they need a new authorization for my...',
                      
                    ),
                    SizedBox(height: 8),
                    EnquiryCard(
                      name: 'Dr.Emily Yu',
                      imagepath: 'assets/image/girl.jpg',
                      time: 'Mon',
                      tag: 'Results',
                      tagColor: Colors.grey,
                      subtitle: 'Lab Results Query',
                      isUnread: false,
                      isUrgent: false,
                      message:
                          'When can I expect the results from the blood work we did...',
                     
                    ),
                    SizedBox(height: 8),
                    EnquiryCard(
                      name: "Dr. Michael Brown",
                      imagepath: 'assets/image/brown.jpg',
                      time: 'Last Week',
                      tag: 'Follow-up',
                      tagColor: Colors.grey,
                      subtitle: 'Post-op Checkin',
                        isUnread: false,
                      isUrgent: false,
                      message:
                          'Just wanted to let you know the swelling has gone down significantly...',
                    
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF38E07B),
          child: const Icon(
            Icons.edit,
            color: Colors.black,
          ),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A2C23).withOpacity(0.9),
            border: Border(
              top: BorderSide(
                color: Colors.white.withOpacity(0.05),
                width: 1,
              ),
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            currentIndex: 2,
            selectedItemColor: const Color(0xFF38E07B),
            unselectedItemColor: const Color(0xFF96C5A9),
            selectedFontSize: 10,
            unselectedFontSize: 10,
        //      onTap: (index) {
        //   // if (index == 3 ) {
        //   //   // Chat icon tapped
        //   //   // Navigator.push(
        //   //   //   context,
        //   //   //   MaterialPageRoute(
        //   //   //     builder: (_) => const NotificationsPage(),
        //   //     ),
        //   //   );
        //   // }
        // },
        
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month),
                label: 'Appts',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.group),
                label: 'Patients',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'person',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notification_add),
                label: 'alters',
              ),
               BottomNavigationBarItem(
                icon: Icon(Icons.chat),
                label: 'chat',
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTab(String label, String value) {
    final isSelected = selectedFilter == value;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = value;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF122017) : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF96C5A9),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EnquiryCard extends StatelessWidget {
  final String name;
  final String imagepath;
  final String time;
  final String tag;
  final Color tagColor;
  final String subtitle;
   final bool isUnread;
  final bool isUrgent;
  final String message;
 

  const EnquiryCard({
    super.key,
    required this.name,
    required this.imagepath,
    required this.time,
    required this.tag,
    required this.tagColor,
    required this.subtitle,
     required this.isUnread,
    required this.isUrgent,
    required this.message,
   
  });

  @override

Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isUnread
            ? const Color(0xFF1A2C23).withOpacity(0.5)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isUrgent
            ? const Border(
                left: BorderSide(color: Colors.red, width: 4),
              )
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Stack(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(imagepath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (isUnread)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: const Color(0xFF38E07B),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF122017),
                          width: 2,
                        ),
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
                  // Name + Time
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: TextStyle(
                            color: isUnread ? Colors.white : Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        time,
                        style: TextStyle(
                          color: isUrgent ? Colors.red : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Tag + Subtitle
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: tagColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          tag.toUpperCase(),
                          style: TextStyle(
                            color: tagColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Message
                  Text(
                    message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
//  chat