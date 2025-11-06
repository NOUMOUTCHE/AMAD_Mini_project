import 'package:flutter/material.dart';

class CategoryDetailPage extends StatefulWidget {
  final String title;
  final String description;

  const CategoryDetailPage({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  int _selectedTab = 0;
  String _selectedSemester = "121221 - (First Year, Semester 1)";

  // Sample data for different semesters
  final Map<String, List<Map<String, dynamic>>> _semesterData = {
    "121221 - (First Year, Semester 1)": [
      {
        'name': "FUNDAMENTALS OF INFORMATION TECHNOLOGY",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "90/100", "weightage": "23/25"},
          {"type": "Theory End Term", "marks": "28/45", "weightage": "32/50"},
          {"type": "Theory Mid Term", "marks": "20/30", "weightage": "14/20"},
        ]
      },
      {
        'name': "FUNDAMENTALS OF INFORMATION TECHNOLOGY-LABORATORY",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "96/100", "weightage": "44/45"},
          {"type": "Practical End Term", "marks": "96/100", "weightage": "48/50"},
        ]
      },
      {
        'name': "PROGRAMMING METHODOLOGIES",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "84/100", "weightage": "21/25"},
          {"type": "Theory End Term", "marks": "30/45", "weightage": "34/50"},
          {"type": "Theory Mid Term", "marks": "14/30", "weightage": "10/20"},
        ]
      },
      {
        'name': "PROGRAMMING METHODOLOGIES-LABORATORY",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "94/100", "weightage": "43/45"},
          {"type": "Practical End Term", "marks": "94/100", "weightage": "47/50"},
        ]
      },
    ],
    "121222 - (First Year, Semester 2)": [
      {
        'name': "DATA STRUCTURES AND ALGORITHMS",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "88/100", "weightage": "22/25"},
          {"type": "Theory End Term", "marks": "32/45", "weightage": "36/50"},
          {"type": "Theory Mid Term", "marks": "18/30", "weightage": "12/20"},
        ]
      },
      {
        'name': "DATABASE MANAGEMENT SYSTEMS",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "92/100", "weightage": "23/25"},
          {"type": "Theory End Term", "marks": "35/45", "weightage": "39/50"},
        ]
      },
    ],
    "122221 - (Second Year, Semester 1)": [
      {
        'name': "OPERATING SYSTEMS",
        'marks': [
          {"type": "Attendance Marks", "marks": "5/5", "weightage": "5/5"},
          {"type": "Continuous Assessment", "marks": "85/100", "weightage": "21/25"},
          {"type": "Theory End Term", "marks": "38/45", "weightage": "42/50"},
        ]
      },
    ],
  };

  // Grade data for semesters
  final Map<String, double> _semesterGrades = {
    "Semester : I": 8.45,
    "Semester : II": 7.85,
    "Semester : III": 7.67,
    "Semester : IV": 8.35,
    "Semester : V": 8.37,
    "Semester : VI": 8.75,
  };

  // Timetable data matching the screenshot structure
  final List<Map<String, dynamic>> _timetableData = [
    {
      'day': 'Monday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'Lecture/G:All C:MTH108/\nR:57-506/S:H2223',
        },
        {
          'time': '10-11AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
      ]
    },
    {
      'day': 'Tuesday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
        {
          'time': '10-11AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
      ]
    },
    {
      'day': 'Wednesday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
        {
          'time': '10-11AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
      ]
    },
    {
      'day': 'Thursday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
        {
          'time': '10-11AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
      ]
    },
    {
      'day': 'Friday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
        {
          'time': '10-11AM',
          'lecture': 'Lecture/G:All C:PHY109/\nR:55-705/S:H2223',
        },
      ]
    },
    {
      'day': 'Saturday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'N/A'
        },
      ]
    },
    {
      'day': 'Sunday',
      'slots': [
        {
          'time': '09-10AM',
          'lecture': 'N/A'
        },
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: widget.title == "Attendance"
          ? _buildFullScreenAttendance()
          : widget.title == "Results"
          ? _buildFullScreenResults()
          : widget.title == "Grade"
          ? _buildFullScreenGrade()
          : widget.title == "TimeTable"
          ? _buildFullScreenTimetable()
          : widget.title == "Library"
          ? _buildFullScreenLibrary()
          : _buildDefaultContent(),
    );
  }

  Widget _buildFullScreenLibrary() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          TextField(
            decoration: InputDecoration(
              hintText: "Search for books...",
              prefixIcon: const Icon(Icons.search, color: Colors.orange),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Popular Books Section
          const Text(
            "Popular Books",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 250,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildBookCard("The Lord of the Rings", "J.R.R. Tolkien"),
                _buildBookCard("The Hitchhiker's Guide to the Galaxy", "Douglas Adams"),
                _buildBookCard("Pride and Prejudice", "Jane Austen"),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Borrowed Books Section
          const Text(
            "My Borrowed Books",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          _buildBorrowedBookItem("Data Structures and Algorithms", "Due: 15-12-2023"),
          _buildBorrowedBookItem("The Catcher in the Rye", "Due: 22-12-2023"),
          const SizedBox(height: 20),

          // Back Button
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookCard(String title, String author) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: Icon(Icons.book, size: 50, color: Colors.orange)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
          Text(author, style: const TextStyle(color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildBorrowedBookItem(String title, String dueDate) {
    return ListTile(
      leading: const Icon(Icons.book_online, color: Colors.orange),
      title: Text(title),
      subtitle: Text(dueDate),
      trailing: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
        child: const Text("Renew"),
      ),
    );
  }


  Widget _buildFullScreenTimetable() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header matching screenshot style
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: const Text(
              "TimeTable",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Timetable content matching screenshot layout
          ..._timetableData.map((dayData) {
            return _buildDaySection(
              dayData['day'] as String,
              (dayData['slots'] as List).cast<Map<String, dynamic>>(),
            );
          }),

          const SizedBox(height: 20),

          // Back Button
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDaySection(String day, List<Map<String, dynamic>> slots) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Day Header - simple text like in screenshot
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            day,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),

        // Time slots
        ...slots.map((slot) {
          return _buildTimeSlotRow(
            slot['time'] as String,
            slot['lecture'] as String,
          );
        }),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildTimeSlotRow(String time, String lecture) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Time column
            Container(
              width: 80,
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8.0),
                  bottomLeft: Radius.circular(8.0),
                ),
              ),
              child: Center(
                child: Text(
                  time,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),

            // Lecture details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  lecture,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullScreenGrade() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          const Text(
            "Overall Performance",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "8.2",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),

          // Semester Grades List
          ..._semesterGrades.entries.map((entry) {
            return _buildSemesterGradeCard(entry.key, entry.value);
          }),

          const SizedBox(height: 20),

          // Back Button
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSemesterGradeCard(String semester, double grade) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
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
          Text(
            semester,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: _getGradeColor(grade),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Text(
              grade.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(double grade) {
    if (grade >= 8.0) return Colors.green;
    if (grade >= 7.0) return Colors.orange;
    return Colors.red;
  }

  Widget _buildFullScreenResults() {
    final currentSemesterData = _semesterData[_selectedSemester] ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          const Text(
            "View Marks",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 16),

          // Dropdown for Semester Selection
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: DropdownButton<String>(
              value: _selectedSemester,
              isExpanded: true,
              underline: const SizedBox(),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.orange),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedSemester = newValue!;
                });
              },
              items: _semesterData.keys.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),

          // Course Marks Cards
          if (currentSemesterData.isEmpty)
            const Center(
              child: Text(
                "No data available for this semester",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          else
            ...currentSemesterData.map((course) {
              return Column(
                children: [
                  _buildCourseMarksCard(
                    courseName: course['name'] as String,
                    marks: (course['marks'] as List).map((mark) {
                      return _buildMarksRow(
                        mark['type'] as String,
                        mark['marks'] as String,
                        mark['weightage'] as String,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }),

          // Back Button
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildCourseMarksCard({
    required String courseName,
    required List<Widget> marks,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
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
          // Course Name
          Text(
            courseName,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 16),

          // Table Header
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Text(
                      "Type",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Text(
                      "Marks",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Text(
                      "Weightage",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Marks Rows
          ...marks,
        ],
      ),
    );
  }

  Widget _buildMarksRow(String type, String marks, String weightage) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(
                  type,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(
                  marks,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(
                  weightage,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ... (Keep all other existing methods unchanged)

  Widget _buildFullScreenAttendance() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Aggregate Attendance
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Column(
              children: [
                const Text(
                  "AGGREGATE ATTENDANCE",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "88%",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange[700],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Course Attendance Cards
          _buildCourseAttendanceCard(
            courseCode: "24CAT-701_24MCA-5_ALL :: MACHINE LEARNING",
            courseType: "Lecture",
            faculty: "Shivam Sharma",
            facultySeating: "28-202-CH23",
            lastAttended: "06/10/2025",
            attendance: "2/3",
            dutyLeaves: "0",
            section: "24MCA5-B",
            rollNo: "24MCA20514",
            percentage: "67%",
          ),
          const SizedBox(height: 16),

          _buildCourseAttendanceCard(
            courseCode: "CONT_24CAH-712 :: UI/UX TOOLS",
            courseType: "Lecture",
            faculty: "Winky Bhatia",
            facultySeating: "NA",
            lastAttended: "06/10/2025",
            attendance: "8/9",
            dutyLeaves: "0",
            section: "24MCA5-B",
            rollNo: "24MCA20514",
            percentage: "89%",
          ),
          const SizedBox(height: 16),

          _buildCourseAttendanceCard(
            courseCode: "24CAT-704_24MCA-5_ALL :: ADVANCED MOBILE APPLICATION DEVELOPMENT",
            courseType: "Lecture",
            faculty: "Ruchika Devi",
            facultySeating: "57-208-WS1",
            lastAttended: "06/10/2025",
            attendance: "5/5",
            dutyLeaves: "0",
            section: "24MCA5-B",
            rollNo: "24MCA20514",
            percentage: "100%",
          ),
          const SizedBox(height: 16),

          _buildCourseAttendanceCard(
            courseCode: "CHE110 - ENVIRONMENTAL STUDIES",
            courseType: "Lecture",
            faculty: "",
            facultySeating: "",
            lastAttended: "06/10/2025",
            attendance: "",
            dutyLeaves: "0",
            section: "24MCA5-B",
            rollNo: "24MCA20514",
            percentage: "",
            group: "Group: 2",
          ),
          const SizedBox(height: 20),

          // Back Button at the bottom
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDefaultContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            widget.description,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),
          if (widget.title == "Assignments")
            _buildAssignmentWithNavigation()
          else if (widget.title == "Announcements")
            _buildAnnouncementsList()
          else
            _buildGenericContent(),
          const Spacer(),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Back to Dashboard'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseAttendanceCard({
    required String courseCode,
    required String courseType,
    required String faculty,
    required String facultySeating,
    required String lastAttended,
    required String attendance,
    required String dutyLeaves,
    required String section,
    required String rollNo,
    required String percentage,
    String group = "",
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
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
          // Percentage Circle
          if (percentage.isNotEmpty)
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _getPercentageColor(percentage),
              ),
              child: Center(
                child: Text(
                  percentage,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            )
          else
            const SizedBox(width: 60),

          const SizedBox(width: 16),

          // Course Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Course Header
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        courseCode,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                    Text(
                      courseType,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Faculty Details
                if (faculty.isNotEmpty) ...[
                  _buildDetailRow("Faculty:", faculty),
                  if (facultySeating.isNotEmpty)
                    _buildDetailRow("Faculty Seating:", facultySeating),
                  if (lastAttended.isNotEmpty)
                    _buildDetailRow("Last Attended:", lastAttended),
                  if (attendance.isNotEmpty)
                    _buildDetailRow("Attended/Delivered:", attendance),
                  if (dutyLeaves.isNotEmpty)
                    _buildDetailRow("Duty Leaves:", dutyLeaves),
                  const SizedBox(height: 8),
                ],

                // Group (if present)
                if (group.isNotEmpty) ...[
                  Text(
                    group,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],

                // Section and Roll No
                Row(
                  children: [
                    Text(
                      "Section:$section",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      "Roll No: $rollNo",
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getPercentageColor(String percentage) {
    final percent = int.tryParse(percentage.replaceAll('%', '')) ?? 0;
    if (percent >= 75) return Colors.green;
    if (percent >= 60) return Colors.orange;
    return Colors.red;
  }

  Widget _buildAssignmentWithNavigation() {
    return Expanded(
      child: Column(
        children: [
          // Bottom Navigation Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                _buildNavItem("Assignment", 0),
                _buildNavItem("Practical", 1),
                _buildNavItem("Reading", 2),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Content based on selected tab
          Expanded(
            child: _buildAssignmentContent(_selectedTab),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          decoration: BoxDecoration(
            color: _selectedTab == index ? Colors.orange : Colors.transparent,
            border: Border(
              right: index < 2 ? BorderSide(color: Colors.grey.shade300) : BorderSide.none,
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: _selectedTab == index ? Colors.white : Colors.orange,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssignmentContent(int tabIndex) {
    switch (tabIndex) {
      case 0: // Assignment
        return ListView(
          children: const [
            ListTile(
              leading: Icon(Icons.assignment, color: Colors.orange),
              title: Text("Data Structures Assignment"),
              subtitle: Text("Due: Tomorrow"),
              trailing: Icon(Icons.warning, color: Colors.red),
            ),
            ListTile(
              leading: Icon(Icons.assignment, color: Colors.orange),
              title: Text("Algorithms Problem Set"),
              subtitle: Text("Due: 3 days"),
              trailing: Icon(Icons.access_time, color: Colors.orange),
            ),
          ],
        );
      case 1: // Practical
        return ListView(
          children: const [
            ListTile(
              leading: Icon(Icons.science, color: Colors.orange),
              title: Text("Physics Lab Experiment"),
              subtitle: Text("Due: Next week"),
              trailing: Icon(Icons.access_time, color: Colors.orange),
            ),
            ListTile(
              leading: Icon(Icons.computer, color: Colors.orange),
              title: Text("Programming Practical"),
              subtitle: Text("Due: 2 days"),
              trailing: Icon(Icons.check_circle_outline, color: Colors.green),
            ),
          ],
        );
      case 2: // Reading
        return ListView(
          children: const [
            ListTile(
              leading: Icon(Icons.menu_book, color: Colors.orange),
              title: Text("Chapter 5 - Data Structures"),
              subtitle: Text("Pages: 45-78"),
            ),
            ListTile(
              leading: Icon(Icons.menu_book, color: Colors.orange),
              title: Text("Research Paper Analysis"),
              subtitle: Text("Due: End of semester"),
            ),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _buildAnnouncementsList() {
    return Expanded(
      child: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.campaign, color: Colors.orange),
            title: Text("Holiday Announcement"),
            subtitle: Text("University will be closed on Monday for Diwali"),
          ),
          ListTile(
            leading: Icon(Icons.campaign, color: Colors.orange),
            title: Text("Exam Schedule Released"),
            subtitle: Text("Final exam schedule has been published"),
          ),
          ListTile(
            leading: Icon(Icons.campaign, color: Colors.orange),
            title: Text("Fee Payment Deadline"),
            subtitle: Text("Last date for fee payment is 25th November"),
          ),
        ],
      ),
    );
  }

  Widget _buildGenericContent() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Icon(Icons.info_outline, size: 50, color: Colors.orange),
          const SizedBox(height: 20),
          const Text(
            "Detailed information about this category will be displayed here.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Explore More'),
          ),
        ],
      ),
    );
  }
}