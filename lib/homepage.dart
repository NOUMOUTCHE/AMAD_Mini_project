import 'package:flutter/material.dart';
import 'category_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  int _notificationCount = 5; // Example notification count
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Bottom navigation bar items
  final List<BottomNavigationBarItem> _bottomNavItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.new_releases),
      label: 'Happenings',
    ),
    const BottomNavigationBarItem(icon: Icon(Icons.storage), label: 'RMS'),
    const BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quick Quiz'),
  ];

  // Pages corresponding to bottom nav items
  late final List<Widget> _pages = [
    _buildDashboardContent(),
    _buildHappeningsContent(),
    _buildRMSContent(),
    _buildQuickQuizContent(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey, // Add key here
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: ShaderMask(
            shaderCallback: (Rect bounds) {
              return const LinearGradient(
                colors: [Colors.white, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds);
            },
            child: const Icon(Icons.menu, color: Colors.white),
          ),
          onPressed: () {
            // Fix: Use the scaffold key to open drawer
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: const Text(
          'Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  // Handle notification bell press
                  _showNotifications(context);
                },
              ),
              if (_notificationCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      _notificationCount > 9
                          ? '9+'
                          : _notificationCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: _bottomNavItems,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Drawer widget
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orangeAccent, Colors.deepOrange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 30,
                  child: Text(
                    'CU',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[700],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Student Portal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.orange),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              // Navigate to profile page
              _showComingSoon(context, 'Profile');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.orange),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              // Navigate to settings page
              _showComingSoon(context, 'Settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.help, color: Colors.orange),
            title: const Text('Help & Support'),
            onTap: () {
              Navigator.pop(context);
              // Navigate to help page
              _showComingSoon(context, 'Help & Support');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              // Handle logout
              _showLogoutConfirmation(context);
            },
          ),
        ],
      ),
    );
  }

  // Show notifications dialog
  void _showNotifications(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.notifications, color: Colors.orange),
              SizedBox(width: 10),
              Text('Notifications'),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: [
                _buildNotificationItem('New assignment posted', '2 hours ago'),
                _buildNotificationItem('Fee payment reminder', '1 day ago'),
                _buildNotificationItem('Class schedule updated', '2 days ago'),
                _buildNotificationItem('Exam results published', '3 days ago'),
                _buildNotificationItem('Library book due soon', '4 days ago'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _notificationCount = 0;
                });
                Navigator.of(context).pop();
              },
              child: const Text('Mark all as read'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNotificationItem(String title, String time) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.orange,
        child: Icon(Icons.notifications, color: Colors.white, size: 20),
      ),
      title: Text(title),
      subtitle: Text(time),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Handle notification tap
      },
    );
  }

  // Logout confirmation
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Implement logout logic here - navigate back to login screen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // Show coming soon message
  void _showComingSoon(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('$feature Coming Soon'),
          content: Text('The $feature feature is under development.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Dashboard Content
  Widget _buildDashboardContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today's Schedule Section
            _buildScheduleSection(),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),

            // Categories Section
            _buildCategoriesHeader(),
            const SizedBox(height: 10),
            const Text(
              "Click on the plus button to add menu grids.",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Grid of Categories (without Dashboard, Happenings, RMS, Quick Quiz)
            _buildCategoriesGrid(),
          ],
        ),
      ),
    );
  }

  // Happenings Content
  Widget _buildHappeningsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Campus News & Updates",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Latest happenings from CU campus",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // News Items List
          _buildNewsItem(
            "8 CU Students kick-start their journey at Reutlingen University, Germany with a 100% tuition fee waiver",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "Pollywood stars Satinder Sartaj and Neeru Bajwa interacted with CU Students",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "Lovely Group Chairman Mr Ramesh Mittal hails Budget- 2023 as booster to Indian Economy",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "Mauritius High Commissioner interacted with CU students",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "CU becomes the only University in India to have Jio True 5G services on its campus",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "CU Verto embarked on her journey to Coventry University, UK",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "CU's Distance Education Students shine in both National & International Sports",
          ),
          const SizedBox(height: 16),

          _buildNewsItem(
            "Ministry of External Affairs & CU organized Public Health & Community Care course for 14 countries' officials",
          ),
          const SizedBox(height: 20),

          // Load More Button
          Center(
            child: ElevatedButton(
              onPressed: () {
                _showComingSoon(context, 'More Happenings');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Load More News'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildNewsItem(String newsText) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // News Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.orange[50],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.new_releases,
              color: Colors.orange[700],
              size: 20,
            ),
          ),
          const SizedBox(width: 12),

          // News Text
          Expanded(
            child: Text(
              newsText,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // RMS Content
  Widget _buildRMSContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Resource Management System",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Access your course materials and resources",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Course List
          _buildCourseItem(
            "24CAT-701: Machine Learning",
            "Dr. Shivam Sharma",
          ),
          const SizedBox(height: 16),
          _buildCourseItem(
            "CONT_24CAH-712: UI/UX Tools",
            "Ms. Winky Bhatia",
          ),
          const SizedBox(height: 16),
          _buildCourseItem(
            "24CAT-704: Advanced Mobile Application Development",
            "Ms. Ruchika Devi",
          ),
          const SizedBox(height: 20),

          // Additional Resources
          const Text(
            "Additional Resources",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          _buildResourceItem("Syllabus", Icons.document_scanner),
          _buildResourceItem("Previous Year Papers", Icons.history),
          _buildResourceItem("E-Books", Icons.book_online),
        ],
      ),
    );
  }

  Widget _buildCourseItem(String courseName, String instructor) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            courseName,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Instructor: $instructor",
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildActionButton("Lecture Notes", Icons.notes),
              _buildActionButton("Recordings", Icons.video_library),
              _buildActionButton("Assignments", Icons.assignment),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String title, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange, size: 24),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }

  Widget _buildResourceItem(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        _showComingSoon(context, title);
      },
    );
  }


  // Quick Quiz Content
  Widget _buildQuickQuizContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quick Quiz",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Test your knowledge with these quizzes",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Quiz List
          _buildQuizItem(
            "Machine Learning Basics",
            "10 Questions",
            "15 Minutes",
          ),
          const SizedBox(height: 16),
          _buildQuizItem(
            "UI/UX Design Principles",
            "15 Questions",
            "20 Minutes",
          ),
          const SizedBox(height: 16),
          _buildQuizItem(
            "Flutter Fundamentals",
            "12 Questions",
            "18 Minutes",
          ),
        ],
      ),
    );
  }

  Widget _buildQuizItem(String title, String questions, String duration) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.help_outline, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(questions, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(width: 16),
                    const Icon(Icons.timer, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(duration, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _showComingSoon(context, title);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
            child: const Text("Start Quiz"),
          ),
        ],
      ),
    );
  }


  Widget _buildScheduleSection() {
    return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Today's Schedule",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CategoryDetailPage(
                      title: "Class Schedule",
                      description:
                          "PHY109 - 55-705 : CULive\nTime: 01-02 PM\nStatus: Present",
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "PHY109",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text("55-705 : CULive"),
                    SizedBox(height: 5),
                    Text("Present", style: TextStyle(color: Colors.red)),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("01-02 PM"),
                        Icon(Icons.more_vert, size: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoriesHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Categories",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Icon(Icons.add_circle_outline, color: Colors.orange),
      ],
    );
  }

  Widget _buildCategoriesGrid() {
    return Builder(
      builder: (context) {
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          childAspectRatio: 0.8,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          children: [
            _buildCategoryItem(
              context,
              "10",
              "Announce",
              Icons.campaign,
              "Announcements",
              "View all important announcements from the university.",
            ),
            _buildCategoryItem(
              context,
              "",
              "Fee Statement",
              Icons.receipt,
              "Fee Statement",
              "View and download your fee statements and receipts.",
            ),
            _buildCategoryItem(
              context,
              "",
              "Attendance",
              Icons.calendar_today,
              "Attendance",
              "Check your attendance records for all subjects.",
            ),
            _buildCategoryItem(
              context,
              "5",
              "Assignment",
              Icons.assignment,
              "Assignments",
              "View and submit your assignments. 5 pending assignments.",
            ),
            _buildCategoryItem(
              context,
              "8.00",
              "Results",
              Icons.bar_chart,
              "Results",
              "Check your latest exam results. Current CGPA: 8.00",
            ),
            _buildCategoryItem(
              context,
              "0",
              "Exams",
              Icons.quiz,
              "Exams",
              "View exam schedule and hall tickets. No upcoming exams.",
            ),
            _buildCategoryItem(
              context,
              "",
              "Library",
              Icons.library_books,
              "Library",
              "Access library resources and check due dates.",
            ),
            _buildCategoryItem(
              context,
              "",
              "Appointment",
              Icons.event_available,
              "Appointments",
              "Schedule appointments with faculty members.",
            ),
            _buildCategoryItem(
              context,
              "",
              "Events",
              Icons.event,
              "Events",
              "View upcoming university events and activities.",
            ),
            // NEW: Grade Category
            _buildCategoryItem(
              context,
              "A+",
              "Grade",
              Icons.grade,
              "Grade",
              "View your academic grades and performance summary.",
            ),
            // NEW: TimeTable Category
            _buildCategoryItem(
              context,
              "",
              "TimeTable",
              Icons.schedule,
              "TimeTable",
              "Check your class schedule and timetable.",
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    String count,
    String title,
    IconData icon,
    String detailTitle,
    String detailDescription,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryDetailPage(
              title: detailTitle,
              description: detailDescription,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (count.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  shape: BoxShape.circle,
                ),
                child: Text(
                  count,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              )
            else
              Icon(icon, color: Colors.orange, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// Temporary LoginScreen class for logout functionality
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Login Screen'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
